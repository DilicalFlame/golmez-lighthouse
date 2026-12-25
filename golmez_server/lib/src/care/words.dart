import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// What people said is kept for thirty days. The chits stay with the plan.
class Words {
  static Future<void> forgetOld(Session session) async {
    final old = DateTime.now().subtract(const Duration(days: 30));
    while (true) {
      final plans = await Plan.db.find(
        session,
        where: (t) => (t.createdAt < old) & t.wordsGone.equals(false),
        limit: 100,
      );
      if (plans.isEmpty) break;
      await Plan.db.update(session, [
        for (final p in plans) without(p, null)..wordsGone = true,
      ]);
    }
    await Report.db.update(session, [
      for (final r in await Report.db.find(
        session,
        where: (t) =>
            (t.createdAt < old) &
            t.excerpt.notEquals(null) &
            t.state.notEquals('open'),
      ))
        r.copyWith(excerpt: null),
    ]);
    // A table nobody came back to still has its talk in the snapshot.
    await Sitting.db.update(session, [
      for (final s in await Sitting.db.find(
        session,
        where: (t) => (t.updatedAt < old) & t.snapshot.notEquals(null),
      ))
        s.copyWith(
          snapshot: null,
          phase: Phase.closed,
          closedAt: DateTime.now(),
        ),
    ]);
  }

  /// [p] without the words of [who], or of everybody.
  static Plan without(Plan p, Set<int>? who) => p.copyWith(
    chits: [
      for (final c in p.chits)
        who == null || who.contains(c.authorId) ? c.copyWith(words: null) : c,
    ],
  );
}
