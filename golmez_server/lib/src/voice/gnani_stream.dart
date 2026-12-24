import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

/// Speech to text for one turn: 16 kHz, 16 bit, mono in; words so far out.
/// Sound is passed on in memory and never kept.
Stream<String> hear(Stream<ByteData> audio) async* {
  final key = Serverpod.instance.getPassword('gnaniApiKey');
  if (key == null || key.isEmpty || key.startsWith('PASTE')) {
    throw StateError('No Gnani key is set');
  }
  final ws = await WebSocket.connect(
    'wss://api.vachana.ai/stt/v3/stream',
    headers: {
      'x-api-key-id': key,
      'model': 'prisma-v3.0',
      'language_code': 'indic-auto', // a list of languages is refused here
      'format': 'codemix', // English words stay in Latin script
      'x-sample-rate': '16000',
      'x-max-speech-s': '6', // a caption at least this often without a pause
    },
  ).timeout(const Duration(seconds: 6));

  final out = StreamController<String>();
  final parts = <int, String>{};
  var finished = false;
  Timer? last;
  final inbox = ws.listen(
    (m) {
      if (m is! String) return;
      final j = jsonDecode(m) as Map<String, dynamic>;
      if (j['type'] == 'transcript') {
        final i = (j['segment_index'] as num?)?.toInt() ?? parts.length;
        parts[i] = (j['text'] as String? ?? '').trim();
        final order = parts.keys.toList()..sort();
        if (!out.isClosed) {
          out.add([for (final k in order) parts[k]].join(' ').trim());
        }
        if (finished) {
          last?.cancel();
          last = Timer(const Duration(milliseconds: 600), out.close);
        }
      } else if (j['type'] == 'error' && !out.isClosed) {
        out.addError(StateError('Gnani: ${j['message']}'));
      }
    },
    onDone: () {
      if (!out.isClosed) out.close();
    },
    onError: (Object e) {
      if (!out.isClosed) out.addError(e);
    },
  );

  var total = 0;
  final rest = BytesBuilder();
  late final StreamSubscription<ByteData> mic;
  void end() {
    if (finished) return;
    finished = true;
    if (rest.isNotEmpty) {
      ws.add(Uint8List(1024)..setAll(0, rest.takeBytes()));
    }
    ws.add(jsonEncode({'type': 'commit'}));
    last = Timer(const Duration(milliseconds: 2500), out.close);
  }

  mic = audio.listen(
    (d) {
      total += d.lengthInBytes;
      if (finished || total > 32000 * 110) return end(); // longest turn is 90 s
      rest.add(d.buffer.asUint8List(d.offsetInBytes, d.lengthInBytes));
      final all = rest.takeBytes();
      var i = 0;
      for (; i + 1024 <= all.length; i += 1024) {
        ws.add(Uint8List.sublistView(all, i, i + 1024));
      }
      rest.add(Uint8List.sublistView(all, i));
    },
    onDone: end,
    onError: (Object _) => end(),
  );
  try {
    yield* out.stream;
  } finally {
    last?.cancel();
    await mic.cancel();
    await inbox.cancel();
    await ws.close();
  }
}
