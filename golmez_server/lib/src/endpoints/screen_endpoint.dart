import 'dart:async';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../table/halls.dart';
import '../table/tables.dart';

class _Pair {
  _Pair(this.code, this.untilMs);
  final String code;
  final int untilMs;
  final claimed = Completer<({int? sitting, int? hall})>();
}

/// The big screen. It has no buttons and receives public things only.
class ScreenEndpoint extends Endpoint {
  static final _pairs = <String, _Pair>{};
  static final _random = Random.secure();
  static const _letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';

  String _pick(int n) => [
    for (var i = 0; i < n; i++) _letters[_random.nextInt(_letters.length)],
  ].join();

  /// Four characters, good for ten minutes and used once.
  Future<PairCode> pair(Session session) async {
    _pairs.removeWhere((_, p) => !p.claimed.isCompleted && p.untilMs < nowMs());
    if (_pairs.length > 5000) {
      throw TableException(code: 'limit_reached', message: 'Try again soon.');
    }
    String code;
    do {
      code = _pick(4);
    } while (_pairs.values.any((p) => p.code == code));
    final token = _pick(32);
    _pairs[token] = _Pair(code, nowMs() + 600000);
    return PairCode(code: code, token: token);
  }

  /// The host ties a waiting screen to the table.
  Future<void> claim(Session session, String code, int sittingId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    if (t.s.hostId != me) {
      throw TableException(
        code: 'host_only',
        message: 'Only the host can do that.',
      );
    }
    _claim(me, code, (sitting: sittingId, hall: null));
  }

  /// The host of a hall shows all its tables.
  Future<void> claimHall(Session session, String code, int hallId) async {
    final (h, me) = await Halls.host(session, hallId);
    _claim(me, code, (sitting: null, hall: h.row.id));
  }

  void _claim(int me, String code, ({int? sitting, int? hall}) what) {
    if (Tables.wrongCodes.blocked(me)) {
      throw TableException(code: 'limit_reached', message: 'Wait a minute.');
    }
    final p = _pairs.values
        .where((p) => p.code == code.trim().toUpperCase())
        .where((p) => !p.claimed.isCompleted && p.untilMs > nowMs())
        .firstOrNull;
    if (p == null) {
      Tables.wrongCodes.add(me);
      throw TableException(
        code: 'table_not_found',
        message: 'No screen shows that code.',
      );
    }
    p.claimed.complete(what);
  }

  Stream<TableEvent> watch(Session session, String token) async* {
    final p = _pairs[token];
    if (p == null) {
      throw TableException(code: 'table_not_found', message: 'Pair again.');
    }
    final what = await p.claimed.future.timeout(
      Duration(milliseconds: max(1, p.untilMs - nowMs())),
      onTimeout: () =>
          throw TableException(code: 'table_not_found', message: 'Pair again.'),
    );
    if (what.hall case final id?) {
      final h = await Halls.get(session, id);
      yield* h
          .watch(session, null)
          .map((v) => TableEvent(seq: 0, serverMs: nowMs(), hall: v));
    } else {
      yield* (await Tables.get(session, what.sitting!)).watch(null);
    }
  }
}
