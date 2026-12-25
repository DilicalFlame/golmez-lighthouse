import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../table/nearby.dart';
import '../table/tables.dart';

/// Care. A person reads reports within a day.
class SafetyEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Never seated together again.
  Future<void> block(Session session, int playerId) async {
    final me = (await Tables.player(session)).id!;
    if (playerId == me) return;
    await PlayerBlock.db.insert(session, [
      PlayerBlock(playerId: me, blockedId: playerId),
    ], ignoreConflicts: true);
    Nearby.part(me, playerId);
  }

  /// Everyone this person has blocked, to change their mind.
  Future<Map<int, String>> blocked(Session session) async {
    final me = (await Tables.player(session)).id!;
    final rows = await PlayerBlock.db.find(
      session,
      where: (t) => t.playerId.equals(me),
    );
    return {
      for (final p in await Player.db.find(
        session,
        where: (t) => t.id.inSet({for (final b in rows) b.blockedId}),
      ))
        p.id!: p.nickname,
    };
  }

  Future<void> unblock(Session session, int playerId) async {
    final me = (await Tables.player(session)).id!;
    await PlayerBlock.db.deleteWhere(
      session,
      where: (t) => t.playerId.equals(me) & t.blockedId.equals(playerId),
    );
  }

  Future<void> report(
    Session session,
    int sittingId,
    int? targetId,
    String reason,
    String? note,
  ) async {
    final (t, me) = await Tables.here(session, sittingId);
    Tables.aiCalls.use(me);
    final said = [
      ...t.s.chits.map((c) => c.words ?? c.text),
      ?t.s.turn?.words,
    ];
    final recent = said.skip(said.length > 3 ? said.length - 3 : 0).join('\n');
    String cut(String s, int n) => s.length > n ? s.substring(s.length - n) : s;
    await Report.db.insertRow(
      session,
      Report(
        sittingId: sittingId,
        reporterId: me,
        targetId: targetId,
        reason: cut(reason, 80),
        note: note == null ? null : cut(note, 500),
        excerpt: cut(recent, 1500),
      ),
    );
  }
}
