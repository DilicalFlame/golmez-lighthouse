import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../care/topic_store.dart';
import '../generated/protocol.dart';
import '../shop/shop.dart';
import '../table/kinds.dart';
import '../table/table_engine.dart';
import '../table/halls.dart';
import '../table/tables.dart';

/// Opening a table and running it.
class SittingEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<T> _do<T>(
    Session session,
    int id,
    T Function(TableEngine e, int me) f,
  ) async {
    final (t, me) = await Tables.seat(session, id);
    return f(t.engine, me);
  }

  Future<TableView> open(Session session, Rules rules) async {
    final me = await Care.sitter(session);
    Tables.aiCalls.use(me.id!);
    if (rules.open || rules.hosted) {
      if (rules.kind != TableKind.round) {
        throw TableException(
          code: 'wrong_phase',
          message: 'Only a Round Table can have strangers or an audience.',
        );
      }
      if (rules.open) {
        await Care.needsAccount(session);
        if (!await Switches.isOn(session, Switches.openTables)) {
          throw TableException(
            code: 'wrong_phase',
            message: 'Open tables are closed tonight.',
          );
        }
      }
    }
    await Shop.mayOpen(session, me.id!, rules);
    final t = await Tables.open(session, me, rules);
    if (rules.kind == TableKind.fixer) {
      final b = brokenPlan();
      t.engine.bringPlan(b.fix, b.topic);
    }
    return t.engine.view(me.id);
  }

  Future<SittingPeek> peek(Session session, String code) async {
    final me = await Tables.player(session);
    if (await Halls.byCode(session, code) case final h?) {
      return SittingPeek(
        sittingId: 0,
        hallId: h.row.id,
        code: code,
        people: [],
        topic: h.row.topic.text,
        full: h.fullFor(me.id!),
        phase: Phase.lobby,
      );
    }
    final t = await Tables.byCode(session, me.id!, code);
    final people = t.engine.seatViews();
    return SittingPeek(
      sittingId: t.s.sittingId,
      code: code,
      people: people,
      topic: (t.s.topic ?? t.s.proposals.firstOrNull)?.text,
      full:
          people.length >= maxSeats &&
          !t.s.rules.hosted &&
          !t.engine.isHere(me.id),
      phase: t.s.phase,
    );
  }

  Future<TableView> join(Session session, String code) async {
    final me = await Care.sitter(session);
    final t = await Tables.byCode(session, me.id!, code);
    await Tables.meet(session, me.id!, t);
    t.engine.join(me);
    return t.engine.view(me.id);
  }

  Future<void> leave(Session session, int sittingId) async {
    final (t, me) = await Tables.here(session, sittingId);
    t.engine.leave(me);
  }

  /// Everything this person may see, now and after every change.
  Stream<TableEvent> watch(Session session, int sittingId) async* {
    final (t, me) = await Tables.here(session, sittingId);
    yield* t.watch(me);
  }

  /// The server's clock. A phone takes the middle of five tries.
  Future<int> time(Session session) async => nowMs();

  Future<void> rules(Session session, int sittingId, Rules rules) async {
    final (t, me) = await Tables.seat(session, sittingId);
    await Shop.mayOpen(session, me, rules);
    t.engine.setRules(me, rules);
  }

  Future<void> start(Session session, int sittingId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.start(me);
    await Shop.started(session, t);
    await TopicStore.count(session, t.s.topic!.text);
  }

  Future<void> ready(Session session, int sittingId, bool on) =>
      _do(session, sittingId, (e, me) => on ? e.ready(me) : e.unready(me));

  Future<void> addMinute(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.addMinute(me));

  Future<void> pause(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.pause(me));

  Future<void> resume(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.resume(me));

  Future<void> giveHost(Session session, int sittingId, int playerId) =>
      _do(session, sittingId, (e, me) => e.giveHost(me, playerId));

  Future<void> sendOut(Session session, int sittingId, int playerId) =>
      _do(session, sittingId, (e, me) => e.sendOut(me, playerId));

  Future<void> again(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.again(me));

  /// Fixer Table: the boxes that look cracked.
  Future<void> crack(Session session, int sittingId, List<int> pieceIds) =>
      _do(session, sittingId, (e, me) => e.crack(me, pieceIds));

  // Sprint Debate.

  Future<void> takeSide(Session session, int sittingId, bool first) =>
      _do(session, sittingId, (e, me) => e.takeSide(me, first));

  Future<void> pourSides(Session session, int sittingId, int a, int b) =>
      _do(session, sittingId, (e, me) => e.pourSides(me, a, b));

  Future<void> swapSides(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.swapSides(me));

  Future<void> makeRound(Session session, int sittingId) =>
      _do(session, sittingId, (e, me) => e.makeRound(me));
}
