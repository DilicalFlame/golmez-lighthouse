import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../table/table_engine.dart';
import '../table/tables.dart';

/// Tables for anyone, and tables with an audience.
class OpenEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _until = {Phase.lobby, Phase.topic, Phase.think, Phase.talk};

  Future<bool> allowed(Session session) =>
      Switches.isOn(session, Switches.openTables);

  Future<Player> _in(Session session) async {
    if (!await allowed(session)) {
      throw TableException(
        code: 'wrong_phase',
        message: 'Open tables are closed tonight.',
      );
    }
    await Care.needsAccount(session);
    return Care.sitter(session);
  }

  Future<List<SittingPeek>> tables(Session session) async {
    final me = await _in(session);
    final apart = await Care.apart(session, me.id!);
    return [
      for (final t in Tables.all)
        if (t.s.rules.open &&
            _until.contains(t.s.phase) &&
            !t.engine.isHere(me.id) &&
            !t.s.blocked.contains(me.id) &&
            !t.engine.people.any(apart.contains))
          SittingPeek(
            sittingId: t.s.sittingId,
            code: t.s.code,
            people: t.engine.seatViews(),
            topic: (t.s.topic ?? t.s.proposals.firstOrNull)?.text,
            size: (t.s.topic ?? t.s.proposals.firstOrNull)?.size,
            full: t.engine.seatViews().length >= maxSeats && !t.s.rules.hosted,
            watching: t.s.guests?.length ?? 0,
            phase: t.s.phase,
          ),
    ];
  }

  /// Takes a chair, or the waiting chair while the others are talking.
  Future<TableView> sit(Session session, int sittingId) async {
    final me = await _in(session);
    final t = await Tables.get(session, sittingId);
    if (!t.s.rules.open) {
      throw TableException(
        code: 'table_not_found',
        message: 'That table is not open.',
      );
    }
    await Tables.meet(session, me.id!, t);
    t.engine.join(me);
    return t.engine.view(me.id);
  }

  // The audience of a hosted table.

  Future<void> askChair(Session session, int sittingId, String why) async {
    final (t, me) = await Tables.here(session, sittingId);
    await _check(session, me, why);
    t.engine.askChair(me, why);
  }

  Future<void> send(Session session, int sittingId, String text) async {
    final (t, me) = await Tables.here(session, sittingId);
    await _check(session, me, text);
    t.engine.send(me, text);
  }

  Future<void> _check(Session session, int me, String text) async {
    if (text.length > 80) {
      throw TableException(code: 'limit_reached', message: 'One short line.');
    }
    Tables.aiCalls.use(me);
    await StopList.check(session, text);
  }

  // The host.

  /// Puts a chit from the audience on the table, or throws it away.
  Future<void> take(Session session, int sittingId, int id, bool yes) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.take(me, id, yes);
  }

  Future<void> giveChair(Session session, int sittingId, int playerId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.giveChair(me, playerId);
  }

  /// Ends somebody's turn and takes them out of the line.
  Future<void> hush(Session session, int sittingId, int playerId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.hush(me, playerId);
  }

  Future<void> removeChit(Session session, int sittingId, int chitId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.removeChit(me, chitId);
  }
}
