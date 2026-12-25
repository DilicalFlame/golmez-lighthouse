import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../table/tables.dart';
import '../voice/gnani_stream.dart';

/// Speech to text. If it fails the turn goes on without captions.
class VoiceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Sound in, captions out to the whole table. Only the speaker is heard.
  /// Returns false when the listening service was not available.
  Future<bool> speak(
    Session session,
    int sittingId,
    int turnId,
    Stream<ByteData> audio,
  ) async {
    final (t, me) = await Tables.seat(session, sittingId);
    final turn = t.s.turn;
    if (turn?.id != turnId || turn?.playerId != me) {
      throw TableException(
        code: 'not_speaker',
        message: 'It is not your turn.',
      );
    }
    if (!await Usage.mayHear(session, t.s.clear)) return false;
    final clock = Stopwatch()..start();
    try {
      await for (final words in hear(audio)) {
        t.engine.heard(turnId, words);
        t.say(TableEvent(seq: t.s.seq, serverMs: nowMs(), caption: words));
      }
      return true;
    } catch (e) {
      session.log('Listening failed: $e', level: LogLevel.warning);
      return false;
    } finally {
      await Usage.add(session, seconds: clock.elapsed.inSeconds);
    }
  }

  /// The voice check: a few words, and what was heard.
  Future<String> check(Session session, Stream<ByteData> audio) async {
    Tables.aiCalls.use((await Tables.player(session)).id!);
    var last = '';
    final clock = Stopwatch()..start();
    try {
      await for (final words in hear(audio)) {
        last = words;
      }
    } catch (e) {
      session.log('Listening failed: $e', level: LogLevel.warning);
      throw TableException(
        code: 'voice_unavailable',
        message: 'I cannot hear anyone right now. Typing works just as well.',
      );
    } finally {
      await Usage.add(session, seconds: clock.elapsed.inSeconds);
    }
    return last;
  }
}
