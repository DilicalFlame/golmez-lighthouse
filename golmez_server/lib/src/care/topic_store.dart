import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../table/topics.dart';

/// Keeps the count of every deck topic, and what keepers added or took back.
class TopicStore {
  /// Reads the keepers' changes into [liveDeck]. Runs when the server starts
  /// and after each change.
  static Future<void> load(Session session) async {
    final rows = await TopicRow.db.find(session, orderBy: (t) => t.id);
    liveDeck = [
      for (final t in deck)
        if (!rows.any((r) => r.text == t.text && r.state != TopicState.live)) t,
      for (final r in rows)
        if (r.state == TopicState.live && !deck.any((t) => t.text == r.text))
          r.card,
    ];
  }

  static TopicRow _fresh(TopicCard t) => TopicRow(
    text: t.text,
    card: t,
    state: TopicState.live,
    approvals: [],
  );

  /// Every topic: what needs a keeper first, then the most skipped.
  static Future<List<TopicRow>> all(Session session) async {
    final rows = await TopicRow.db.find(session);
    double skips(TopicRow r) => r.skips / max(1, r.plays + r.skips);
    return [
      ...rows,
      for (final t in deck)
        if (!rows.any((r) => r.text == t.text)) _fresh(t),
    ]..sort((a, b) {
      final d = b.state.index.sign - a.state.index.sign;
      return d != 0 ? d : skips(b).compareTo(skips(a));
    });
  }

  static Future<TopicRow?> find(Session session, String text) async {
    final row = await TopicRow.db.findFirstRow(
      session,
      where: (t) => t.text.equals(text),
    );
    if (row != null) return row;
    final card = deck.where((t) => t.text == text).firstOrNull;
    return card == null ? null : _fresh(card);
  }

  static Future<TopicRow> save(Session session, TopicRow r) async =>
      r.id == null
      ? await TopicRow.db.insertRow(session, r)
      : await TopicRow.db.updateRow(session, r);

  // ponytail: two tables starting in the same moment may count once. Good
  // enough to see which topics people skip.
  static Future<void> count(
    Session session,
    String text, {
    bool skipped = false,
  }) async {
    final r = await find(session, text);
    if (r == null) return; // their own words are not counted
    skipped ? r.skips++ : r.plays++;
    await save(session, r);
  }
}
