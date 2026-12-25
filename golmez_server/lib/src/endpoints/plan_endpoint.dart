import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../score/score.dart';
import '../safety/stop_list.dart';
import '../table/tables.dart';
import 'public_endpoint.dart' show forEveryone;

/// Choosing, making and sealing, and the shelf of finished plans.
class PlanEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> keep(Session session, int sittingId, List<int> chitIds) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.keep(me, chitIds);
  }

  Future<void> chooseShape(
    Session session,
    int sittingId,
    PlanShape shape,
  ) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.voteShape(me, shape);
  }

  Future<void> fetch(Session session, int sittingId, int chitId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.fetchChit(me, chitId);
  }

  Future<void> hold(Session session, int sittingId, int pieceId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.hold(me, pieceId);
  }

  Future<void> release(Session session, int sittingId, int pieceId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.release(me, pieceId);
  }

  /// Live positions. Never stored.
  Future<void> move(
    Session session,
    int sittingId,
    int? pieceId,
    double x,
    double y,
  ) async {
    final (t, me) = await Tables.seat(session, sittingId);
    if (!t.engine.mayMove(me, pieceId) || !x.isFinite || !y.isFinite) return;
    t.say(
      TableEvent(
        seq: t.s.seq,
        serverMs: nowMs(),
        hand: Hand(playerId: me, pieceId: pieceId, x: x, y: y),
      ),
    );
  }

  Future<PlanPiece> put(Session session, int sittingId, PlanPiece piece) async {
    final (t, me) = await Tables.seat(session, sittingId);
    final text = piece.text;
    if (text != null) {
      final same = t.s.pieces.any((p) => p.id == piece.id && p.text == text);
      final chit = t.s.chits.any((c) => c.text == text);
      if (!same && !chit) await StopList.check(session, text);
    }
    return t.engine.put(me, piece);
  }

  Future<void> remove(Session session, int sittingId, int pieceId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.remove(me, pieceId);
  }

  Future<void> undo(Session session, int sittingId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.undo(me);
  }

  Future<void> seal(
    Session session,
    int sittingId,
    bool yes,
    String? reason,
  ) async {
    final (t, me) = await Tables.seat(session, sittingId);
    const reasons = {
      'We forgot someone',
      'A step is unclear',
      'It could go wrong',
      'I do not agree with it',
    };
    t.engine.seal(me, yes, reasons.contains(reason) ? reason : null);
  }

  Future<void> pourOwn(Session session, int sittingId, int value) async {
    final (t, me) = await Tables.seat(session, sittingId);
    t.engine.pourOwn(me, value);
  }

  // --------------------------------------------------------------- shelf

  Future<List<Plan>> mine(Session session) async {
    final me = await Tables.player(session);
    final links = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.equals(me.id),
      orderBy: (t) => t.planId.desc(),
      limit: 100,
    );
    return Plan.db.find(
      session,
      where: (t) => t.id.inSet({for (final l in links) l.planId}),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<Plan> get(Session session, int planId) async {
    final me = await Tables.player(session);
    final link = await PlanMember.db.findFirstRow(
      session,
      where: (t) => t.planId.equals(planId) & t.playerId.equals(me.id),
    );
    final plan = link == null ? null : await Plan.db.findById(session, planId);
    return plan ??
        (throw TableException(
          code: 'plan_not_found',
          message: 'That plan is not on your shelf.',
        ));
  }

  /// Opens a Fixer Table around a finished plan: your own, or a public one.
  Future<TableView> remake(Session session, int planId, Pace pace) async {
    final me = await Tables.player(session);
    Tables.aiCalls.use(me.id!);
    final shown = await Plan.db.findById(session, planId);
    final plan = shown != null && shown.shown
        ? shown
        : await get(session, planId);
    final t = await Tables.open(
      session,
      me,
      Rules(pace: pace, kind: TableKind.fixer),
    );
    t.engine.bringPlan(
      Fix(
        planId: plan.id,
        title: plan.title,
        shape: plan.shape,
        pieces: plan.pieces,
        score: plan.score,
        why: plan.verdict?.weakest?.why,
      ),
      plan.topic,
    );
    return t.engine.view(me.id);
  }

  /// One of the authors says yes, or takes it back. It is public only while
  /// every one of them says yes.
  Future<Plan> show(
    Session session,
    int planId,
    bool yes,
    bool hideNames,
  ) async {
    final me = (await Tables.player(session)).id!;
    await get(session, planId); // only its authors get further
    return session.db.transaction((tx) async {
      final plan = (await Plan.db.findById(
        session,
        planId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      ))!;
      final said = {...?plan.consents}..remove(me);
      if (yes) said.add(me);
      final all = plan.people.every((p) => said.contains(p.playerId));
      // World plans are read by a keeper before everyone sees them.
      final free = plan.topic.size != TopicSize.world || plan.cleared;
      return Plan.db.updateRow(
        session,
        plan.copyWith(
          consents: said.toList(),
          shown: all && free,
          waiting: all && !free,
          shownAt: !(all && free)
              ? null
              : plan.shown
              ? plan.shownAt
              : DateTime.now(),
          // One person who wants to stay unnamed is enough.
          hideNames: yes
              ? hideNames || (plan.hideNames && said.length > 1)
              : plan.hideNames,
        ),
        transaction: tx,
      );
    });
  }

  /// Chai for a public plan, 1 to 5. Nobody pours for their own.
  Future<void> pourPublic(Session session, int planId, int value) async {
    final me = (await Care.sitter(session)).id!;
    final p = await Plan.db.findById(session, planId);
    if (p == null || !p.shown || value < 1 || value > 5) {
      throw TableException(code: 'wrong_phase', message: 'Not now.');
    }
    final own = await PlanMember.db.count(
      session,
      where: (t) => t.planId.equals(planId) & t.playerId.equals(me),
    );
    if (own > 0) {
      throw TableException(
        code: 'own_turn',
        message: 'Nobody pours for their own plan.',
      );
    }
    await session.db.transaction((tx) async {
      await PlanPour.db.deleteWhere(
        session,
        where: (t) => t.planId.equals(planId) & t.playerId.equals(me),
        transaction: tx,
      );
      await PlanPour.db.insertRow(
        session,
        PlanPour(planId: planId, playerId: me, value: value),
        transaction: tx,
      );
    });
  }

  /// Public plans of the last seven days, the warmest first. The owl only
  /// opens the gate at 70.
  Future<List<WeekPlan>> week(Session session) async {
    final me = (await Tables.player(session)).id!;
    final plans = await Plan.db.find(
      session,
      where: (t) =>
          t.shown.equals(true) &
          (t.score >= 70) &
          (t.shownAt > DateTime.now().subtract(const Duration(days: 7))),
      orderBy: (t) => t.id.desc(),
      limit: 100,
    );
    final ids = {for (final p in plans) p.id!};
    final pours = await PlanPour.db.find(
      session,
      where: (t) => t.planId.inSet(ids),
    );
    final mine = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.equals(me) & t.planId.inSet(ids),
    );
    return [
      for (final p in plans)
        if ([
              for (final x in pours)
                if (x.planId == p.id) x,
            ]
            case final got)
          WeekPlan(
            plan: forEveryone(p, names: !p.hideNames),
            pours: got.length,
            // Two people could work out each other's glass.
            warmth: got.length < 3
                ? null
                : warmth([for (final x in got) x.value]),
            myPour: got.where((x) => x.playerId == me).firstOrNull?.value,
            mine: mine.any((m) => m.planId == p.id),
          ),
    ]..sort((a, b) {
      final d = (b.warmth ?? -1) - (a.warmth ?? -1);
      return d != 0 ? d : b.pours - a.pours;
    });
  }

  /// The fourth star is given by life, a week later.
  Future<Plan> worked(Session session, int planId, String answer) async {
    final plan = await get(session, planId);
    if (!const {'worked', 'partly', 'failed', 'never'}.contains(answer)) {
      throw TableException(code: 'wrong_phase', message: 'Not now.');
    }
    return Plan.db.updateRow(session, plan.copyWith(worked: answer));
  }
}
