import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../table/tables.dart';

/// Care. A person reads reports within a day.
class SafetyEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> report(
    Session session,
    int sittingId,
    int? targetId,
    String reason,
    String? note,
  ) async {
    final (t, me) = await Tables.seat(session, sittingId);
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
