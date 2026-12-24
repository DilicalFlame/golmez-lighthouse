import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../table/tables.dart';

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

  /// The fourth star is given by life, a week later.
  Future<Plan> worked(Session session, int planId, String answer) async {
    final plan = await get(session, planId);
    if (!const {'worked', 'partly', 'failed', 'never'}.contains(answer)) {
      throw TableException(code: 'wrong_phase', message: 'Not now.');
    }
    return Plan.db.updateRow(session, plan.copyWith(worked: answer));
  }
}
