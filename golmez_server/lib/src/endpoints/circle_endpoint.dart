import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../table/tables.dart';
import '../table/topics.dart';
import 'public_endpoint.dart' show forEveryone;

/// Standing groups: the same friends, a topic every week and a shelf.
class CircleEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _most = 45, _mostMine = 10;
  static const _letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();

  Future<List<CircleView>> mine(Session session) async {
    final me = await Tables.player(session);
    final ids = await _ids(session, me.id!);
    final rows = await Circle.db.find(
      session,
      where: (t) => t.id.inSet(ids),
      orderBy: (t) => t.id,
    );
    return [for (final c in rows) await _view(session, c, me.id!)];
  }

  Future<CircleView> create(Session session, String name) async {
    final me = await Tables.player(session);
    final words = name.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (words.isEmpty || words.length > 24) {
      throw TableException(code: 'empty', message: 'Up to 24 letters.');
    }
    await _room(session, me.id!);
    Tables.aiCalls.use(me.id!);
    await StopList.check(session, words);
    final c = await Circle.db.insertRow(
      session,
      Circle(
        name: words,
        code: [
          for (var i = 0; i < 6; i++)
            _letters[_random.nextInt(_letters.length)],
        ].join(),
      ),
    );
    await CircleMember.db.insertRow(
      session,
      CircleMember(circleId: c.id!, playerId: me.id!),
    );
    return _view(session, c, me.id!);
  }

  Future<CircleView> join(Session session, String code) async {
    final me = await Tables.player(session);
    if (Tables.wrongCodes.blocked(me.id!)) {
      throw TableException(code: 'limit_reached', message: 'Wait a minute.');
    }
    final c = await Circle.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code.trim().toUpperCase()),
    );
    if (c == null) {
      Tables.wrongCodes.add(me.id!);
      throw TableException(
        code: 'circle_not_found',
        message: 'No circle has that code.',
      );
    }
    final here = await CircleMember.db.find(
      session,
      where: (t) => t.circleId.equals(c.id!),
    );
    if (!here.any((m) => m.playerId == me.id)) {
      if (here.length >= _most) {
        throw TableException(
          code: 'limit_reached',
          message: 'That circle is full.',
        );
      }
      await _room(session, me.id!);
      await CircleMember.db.insertRow(
        session,
        CircleMember(circleId: c.id!, playerId: me.id!),
      );
    }
    return _view(session, c, me.id!);
  }

  /// The last one out closes the circle.
  Future<void> leave(Session session, int circleId) async {
    final me = await Tables.player(session);
    final gone = await CircleMember.db.deleteWhere(
      session,
      where: (t) => t.circleId.equals(circleId) & t.playerId.equals(me.id!),
    );
    if (gone.isEmpty) return;
    final left = await CircleMember.db.count(
      session,
      where: (t) => t.circleId.equals(circleId),
    );
    if (left == 0) {
      await Circle.db.deleteWhere(session, where: (t) => t.id.equals(circleId));
    }
  }

  /// Tells a circle that this table has free chairs.
  Future<void> call(Session session, int circleId, int sittingId) async {
    final (t, me) = await Tables.seat(session, sittingId);
    if (!(await _ids(session, me)).contains(circleId)) {
      throw TableException(
        code: 'circle_not_found',
        message: 'You are not in that circle.',
      );
    }
    t.engine.call(me, circleId);
  }

  /// What the terrace shows first: open tables, then remade plans.
  Future<News> news(Session session) async {
    final me = await Tables.player(session);
    final circles = await _ids(session, me.id!);
    final mine = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.equals(me.id!),
    );
    final again = mine.isEmpty
        ? const <Plan>[]
        : await Plan.db.find(
            session,
            where: (t) => t.remakeOf.inSet({for (final m in mine) m.planId}),
            orderBy: (t) => t.createdAt.desc(),
            limit: 20,
          );
    return News(
      tables: [
        for (final t in Tables.calling(circles))
          if (t.engine.seatOf(me.id) == null && !t.s.blocked.contains(me.id))
            SittingPeek(
              sittingId: t.s.sittingId,
              code: t.s.code,
              people: t.engine.seatViews(),
              topic: t.s.proposals.firstOrNull?.text,
              full: t.engine.seatViews().length >= 8,
              phase: t.s.phase,
            ),
      ],
      remakes: [
        for (final p in again)
          if (!p.people.any((s) => s.playerId == me.id))
            Remake(
              who:
                  (p.people.where((s) => s.host).firstOrNull ??
                          p.people.firstOrNull)
                      ?.nickname ??
                  'Someone',
              title: p.title,
              score: p.score,
              at: p.createdAt,
            ),
      ],
    );
  }

  Future<Set<int>> _ids(Session session, int me) async => {
    for (final m in await CircleMember.db.find(
      session,
      where: (t) => t.playerId.equals(me),
    ))
      m.circleId,
  };

  Future<void> _room(Session session, int me) async {
    if ((await _ids(session, me)).length >= _mostMine) {
      throw TableException(
        code: 'limit_reached',
        message: 'Ten circles at most. Leave one first.',
      );
    }
  }

  Future<CircleView> _view(Session session, Circle c, int me) async {
    final members = {
      for (final m in await CircleMember.db.find(
        session,
        where: (t) => t.circleId.equals(c.id!),
      ))
        m.playerId,
    };
    final players = await Player.db.find(
      session,
      where: (t) => t.id.inSet(members),
      orderBy: (t) => t.id,
    );
    final links = await PlanMember.db.find(
      session,
      where: (t) => t.playerId.inSet(members),
    );
    final makers = <int, Set<int>>{};
    for (final l in links) {
      (makers[l.planId] ??= {}).add(l.playerId);
    }
    final together = {
      for (final e in makers.entries)
        if (e.value.length > 1) e.key,
    };
    // ponytail: reads up to 200 plans for one page; a circle id on each plan
    // when circles grow old.
    final plans = await Plan.db.find(
      session,
      where: (t) => t.id.inSet(together),
      orderBy: (t) => t.id.desc(),
      limit: 200,
    );
    final now = DateTime.now().toUtc();
    final day = DateTime.utc(now.year, now.month, now.day);
    final monday = day.subtract(Duration(days: day.weekday - 1));
    final week = monday.difference(DateTime.utc(2026)).inDays ~/ 7;
    final topic = liveDeck[(week * 7 + c.id!) % liveDeck.length];
    return CircleView(
      id: c.id!,
      name: c.name,
      code: c.code,
      people: [
        for (final p in players)
          CircleSeat(nickname: p.nickname, person: p.person),
      ],
      topic: topic,
      sat: {
        for (final p in plans)
          if (p.topic.text == topic.text && p.createdAt.isAfter(monday))
            ...makers[p.id]!,
      }.length,
      shelf: [
        for (final p in plans)
          if (makers[p.id]!.contains(me))
            p
          else if (p.shown)
            forEveryone(p, names: !p.hideNames),
      ],
    );
  }
}
