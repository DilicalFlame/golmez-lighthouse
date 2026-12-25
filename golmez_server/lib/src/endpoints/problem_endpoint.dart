import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../table/tables.dart';
import 'public_endpoint.dart' show forEveryone;

/// Real problems from outside. The owl only sorts; three named people decide.
class ProblemEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _panel = 3;

  Never _no(String code, String words) =>
      throw TableException(code: code, message: words);

  Future<Problem> _problem(Session session, int id) async =>
      await Problem.db.findById(session, id) ??
      _no('nothing', 'That problem is gone.');

  Future<List<ProblemView>> list(Session session) async {
    final me = (await Tables.player(session)).id!;
    final all = await Problem.db.find(
      session,
      orderBy: (t) => t.closesAt.desc(),
      limit: 30,
    );
    return [for (final p in all) await _view(session, p, me)];
  }

  Future<ProblemView> _view(Session session, Problem p, int me) async {
    final entries = await ProblemEntry.db.find(
      session,
      where: (t) => t.problemId.equals(p.id!),
    );
    final mine = await PlanMember.db.find(
      session,
      where: (t) =>
          t.playerId.equals(me) &
          t.planId.inSet({for (final e in entries) e.planId}),
    );
    final won = entries.where((e) => e.id == p.winnerId).firstOrNull;
    final votes = won == null
        ? const <ProblemVote>[]
        : await ProblemVote.db.find(
            session,
            where: (t) => t.entryId.equals(won.id!),
          );
    final names = {
      for (final k in await Player.db.find(
        session,
        where: (t) => t.id.inSet({for (final v in votes) v.keeperId}),
      ))
        k.id!: k.nickname,
    };
    final plan = won == null
        ? null
        : await Plan.db.findById(session, won.planId);
    return ProblemView(
      id: p.id!,
      title: p.title,
      by: p.by,
      prize: p.prize,
      closesAt: p.closesAt,
      sent: entries.where((e) => e.sent).length,
      mine: [
        for (final e in entries)
          if (mine.any((m) => m.planId == e.planId))
            await _entry(session, e, me, const []),
      ],
      winner: plan == null ? null : forEveryone(plan, names: false),
      reasons: [
        for (final v in votes)
          '${names[v.keeperId] ?? 'A keeper'}: ${v.reason}',
      ],
    );
  }

  Future<EntryView> _entry(
    Session session,
    ProblemEntry e,
    int me,
    List<ProblemVote> votes,
  ) async {
    final plan = (await Plan.db.findById(session, e.planId))!;
    return EntryView(
      id: e.id!,
      plan: forEveryone(plan, names: false),
      agreed: e.agreed.length,
      need: await PlanMember.db.count(
        session,
        where: (t) => t.planId.equals(e.planId),
      ),
      iAgreed: e.agreed.contains(me),
      sent: e.sent,
      votes: votes.where((v) => v.entryId == e.id).length,
      iVoted: votes.any((v) => v.entryId == e.id && v.keeperId == me),
    );
  }

  /// One author says yes, or takes it back. It goes when all of them have.
  Future<ProblemView> enter(
    Session session,
    int problemId,
    int planId,
    bool yes,
  ) async {
    final me = (await Care.sitter(session)).id!;
    final p = await _problem(session, problemId);
    if (!p.closesAt.isAfter(DateTime.now())) {
      _no('wrong_phase', 'It has closed.');
    }
    await session.db.transaction((tx) async {
      // The plan's row is locked, so two last yeses cannot miss each other.
      final plan = await Plan.db.findById(
        session,
        planId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      final people = await PlanMember.db.find(
        session,
        where: (t) => t.planId.equals(planId),
        transaction: tx,
      );
      if (plan == null || !people.any((m) => m.playerId == me)) {
        _no('plan_not_found', 'That plan is not on your shelf.');
      }
      if (plan.topic.text != p.title || !plan.sealed) {
        _no('wrong_phase', 'Only a sealed plan made for this problem.');
      }
      final e =
          await ProblemEntry.db.findFirstRow(
            session,
            where: (t) =>
                t.problemId.equals(problemId) & t.planId.equals(planId),
            transaction: tx,
          ) ??
          await ProblemEntry.db.insertRow(
            session,
            ProblemEntry(problemId: problemId, planId: planId, agreed: []),
            transaction: tx,
          );
      final agreed = {...e.agreed}..remove(me);
      if (yes) agreed.add(me);
      await ProblemEntry.db.updateRow(
        session,
        e.copyWith(
          agreed: agreed.toList(),
          sent: people.every((m) => agreed.contains(m.playerId)),
        ),
        transaction: tx,
      );
    });
    return _view(session, p, me);
  }

  // The keepers.

  Future<void> post(
    Session session,
    String title,
    String by,
    String prize,
    DateTime closesAt,
  ) async {
    final me = await Care.keeper(session);
    String line(String s, int most) {
      final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
      return t.isEmpty || t.length > most
          ? _no('empty', 'Fill every line, at most $most letters.')
          : t;
    }

    final now = DateTime.now();
    if (closesAt.isBefore(now) ||
        closesAt.isAfter(now.add(const Duration(days: 366)))) {
      _no('wrong_phase', 'Pick a day within the next year.');
    }
    final p = await Problem.db.insertRow(
      session,
      Problem(
        title: line(title, 140),
        by: line(by, 60),
        prize: line(prize, 60),
        closesAt: closesAt,
      ),
    );
    await Care.log(session, me, 'problem', p.id!);
  }

  /// Plans that were sent, the owl's favourites first. Without names.
  Future<List<EntryView>> entries(Session session, int problemId) async {
    final me = await Care.keeper(session);
    final all = await ProblemEntry.db.find(
      session,
      where: (t) => t.problemId.equals(problemId) & t.sent.equals(true),
    );
    final votes = await ProblemVote.db.find(
      session,
      where: (t) => t.problemId.equals(problemId),
    );
    return [for (final e in all) await _entry(session, e, me, votes)]
      ..sort((a, b) => (b.plan.score ?? 0) - (a.plan.score ?? 0));
  }

  /// One vote each, with a reason everyone will read. Three for the same plan
  /// decide it.
  Future<bool> decide(
    Session session,
    int problemId,
    int entryId,
    String reason,
  ) async {
    final me = await Care.keeper(session);
    final why = reason.trim();
    if (why.length < 5 || why.length > 200) {
      _no('empty', 'Write why, in 5 to 200 letters.');
    }
    final done = await session.db.transaction((tx) async {
      final p = await Problem.db.findById(
        session,
        problemId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      final e = await ProblemEntry.db.findById(
        session,
        entryId,
        transaction: tx,
      );
      if (p == null || e == null || e.problemId != problemId || !e.sent) {
        _no('nothing', 'That plan was not sent.');
      }
      if (p.winnerId != null) _no('wrong_phase', 'It has been decided.');
      if (p.closesAt.isAfter(DateTime.now())) {
        _no('wrong_phase', 'Tables may still send plans.');
      }
      final own = await PlanMember.db.count(
        session,
        where: (t) =>
            t.playerId.equals(me) &
            t.planId.inSet({
              e.planId,
            }),
        transaction: tx,
      );
      if (own > 0) _no('keepers_only', 'You made this plan.');
      await ProblemVote.db.deleteWhere(
        session,
        where: (t) => t.problemId.equals(problemId) & t.keeperId.equals(me),
        transaction: tx,
      );
      await ProblemVote.db.insertRow(
        session,
        ProblemVote(
          problemId: problemId,
          entryId: entryId,
          keeperId: me,
          reason: why,
        ),
        transaction: tx,
      );
      final n = await ProblemVote.db.count(
        session,
        where: (t) => t.entryId.equals(entryId),
        transaction: tx,
      );
      if (n < _panel) return false;
      await Problem.db.updateRow(
        session,
        p.copyWith(winnerId: entryId),
        transaction: tx,
      );
      return true;
    });
    await Care.log(session, me, 'problem vote', entryId, why);
    return done;
  }
}
