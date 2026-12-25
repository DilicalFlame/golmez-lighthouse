import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

/// The microphone: 16 kHz, 16 bit, mono. Nothing is ever written to disk.
class Mic {
  final _rec = AudioRecorder();

  /// How loud it is now, 0 to 1. Drives the wave on the screen.
  final level = ValueNotifier<double>(0);

  /// Null when the person has not allowed the microphone.
  Future<Stream<ByteData>?> open() async {
    if (!await _rec.hasPermission()) return null;
    final sound = await _rec.startStream(
      const RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: 16000,
        numChannels: 1,
        echoCancel: true,
        noiseSuppress: true,
      ),
    );
    return sound.map((bytes) {
      final data = ByteData.sublistView(Uint8List.fromList(bytes));
      var sum = 0.0;
      final n = data.lengthInBytes ~/ 2;
      for (var i = 0; i < n; i += 4) {
        final v = data.getInt16(i * 2, Endian.little) / 32768;
        sum += v * v;
      }
      level.value = n == 0 ? 0 : min(1, sqrt(sum / (n / 4)) * 6);
      return data;
    });
  }

  Future<void> stop() async {
    await _rec.stop();
    level.value = 0;
  }

  Future<void> dispose() async {
    await _rec.dispose();
    level.dispose();
  }
}
