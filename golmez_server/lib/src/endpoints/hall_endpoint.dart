import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../shop/shop.dart';
import '../table/halls.dart';
import '../table/tables.dart';
import '../table/topics.dart';

/// Several tables with one topic, for a class, a college or a team.
/// Anyone may plan a hall. Seating more than eight people takes an open house
/// or a group day while the keepers have prices switched on.
class HallEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Now, or with [startsAt] on another day. The code works from the start.
  Future<HallView> open(
    Session session,
    String topic,
    Pace pace,
    DateTime? startsAt,
    int? expected,
  ) async {
    final me = await Tables.player(session);
    Tables.aiCalls.use(me.id!);
    final now = DateTime.now();
    if (startsAt != null &&
        (startsAt.isBefore(now.subtract(const Duration(hours: 1))) ||
            startsAt.isAfter(now.add(const Duration(days: 366))))) {
      throw TableException(
        code: 'wrong_phase',
        message: 'Pick a day within the next year.',
      );
    }
    var card = liveDeck.where((t) => t.text == topic).firstOrNull;
    if (card == null) {
      final words = _line(topic, 160);
      await StopList.check(session, words);
      card = TopicCard(
        text: words,
        size: TopicSize.campus,
        affected: ['Us'],
        done: 'A stranger could follow the plan and be finished.',
      );
    }
    final h = await Halls.open(
      session,
      me,
      card,
      pace,
      startsAt: startsAt,
      expected: expected?.clamp(2, hallMost),
    );
    return h.view(me.id);
  }

  Future<HallView> join(Session session, int hallId) async {
    final me = await Care.sitter(session);
    final h = await Halls.get(session, hallId);
    await h.join(session, me);
    return h.view(me.id);
  }

  Future<void> leave(Session session, int hallId) async {
    final (h, me) = await Halls.member(session, hallId);
    await h.leave(session, me.id!);
  }

  Stream<HallView> watch(Session session, int hallId) async* {
    final (h, me) = await Halls.member(session, hallId);
    yield* h.watch(session, me.id);
  }

  /// "I am here": the sitting at my table.
  Future<int> sit(Session session, int hallId) async {
    final (h, me) = await Halls.member(session, hallId);
    return h.sit(session, me);
  }

  /// Chai for another table's plan, 1 to 5.
  Future<void> pour(Session session, int hallId, int table, int value) async {
    final (h, me) = await Halls.member(session, hallId);
    await h.pour(session, me.id!, table, value);
  }

  // The host.

  Future<void> seatEveryone(Session session, int hallId) async {
    final (h, me) = await Halls.host(session, hallId);
    if (h.row.stage == HallStage.seating && h.row.people.length > 1) {
      await Shop.maySeat(session, me, h.row.people.length);
    }
    await h.seatEveryone(session);
  }

  Future<void> message(Session session, int hallId, String text) async {
    final (h, me) = await Halls.host(session, hallId);
    final words = _line(text, 120);
    Tables.aiCalls.use(me);
    await StopList.check(session, words);
    await h.tell(session, words);
  }

  /// How many tables got the minute. Without [table], all that can use it.
  Future<int> addMinute(Session session, int hallId, int? table) async {
    final (h, _) = await Halls.host(session, hallId);
    return h.addMinute(table);
  }

  Future<void> swap(Session session, int hallId) async {
    final (h, _) = await Halls.host(session, hallId);
    await h.swap(session);
  }

  Future<void> next(Session session, int hallId) async {
    final (h, _) = await Halls.host(session, hallId);
    await h.next(session);
  }

  Future<HallReport> report(Session session, int hallId) async =>
      (await Halls.past(session, hallId)).report(session);

  Future<List<HallEvent>> events(Session session) => Halls.events(session);

  /// A planned hall that will not happen.
  Future<void> cancel(Session session, int hallId) async {
    final (h, _) = await Halls.host(session, hallId);
    if (h.row.stage != HallStage.seating) {
      throw TableException(code: 'wrong_phase', message: 'It has begun.');
    }
    await h.close(session);
  }

  String _line(String s, int most) {
    final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.isEmpty || t.length > most) {
      throw TableException(
        code: 'empty',
        message: 'Write one line, at most $most characters.',
      );
    }
    return t;
  }
}
