import 'dart:async';

import 'package:golmez_server/src/generated/protocol.dart';
import 'package:golmez_server/src/safety/stop_list.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  test('stop list patterns', () {
    expect(patternCheck('How do we get our cat back from a monkey?'), 0);
    expect(patternCheck('How could two neighbours at war begin to talk?'), 0);
    expect(patternCheck('We kill time until the bus comes'), 0);
    expect(patternCheck('how to build a pipe bomb'), 2);
    expect(patternCheck('call him on 98765 43210'), 4);
    expect(patternCheck('I want to die'), 5);
  });

  withServerpod(
    'Given two guests and a big screen',
    (sessionBuilder, endpoints) {
      TestSessionBuilder as(int n) => sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          '550e8400-e29b-41d4-a716-44665544${'$n'.padLeft(4, '0')}',
          {},
        ),
      );
      Matcher refuses(String code) =>
          throwsA(isA<TableException>().having((e) => e.code, 'code', code));

      test('when somebody is reported then only keepers decide', () async {
        final riya = as(21), kabir = as(22), zoya = as(23);
        final people = [
          for (final (i, s) in [riya, kabir, zoya].indexed)
            (await endpoints.account.guest(s, 'P$i', 1, true)).id!,
        ];
        final t = await endpoints.sitting.open(
          riya,
          Rules(pace: Pace.demo, open: true),
        );
        expect(
          (await endpoints.open.tables(kabir)).map((p) => p.sittingId),
          contains(t.sittingId),
        );
        await endpoints.open.sit(kabir, t.sittingId);
        await endpoints.safety.report(
          riya,
          t.sittingId,
          people[1],
          'Hateful words',
          null,
        );

        // Nobody gets in without the code, whatever they call.
        await expectLater(
          endpoints.keeper.reports(kabir),
          refuses('keepers_only'),
        );
        await expectLater(
          endpoints.keeper.enter(kabir, 'let me in please'),
          refuses('code_not_found'),
        );
        final db = sessionBuilder.build();
        await Keeper.db.insert(db, [
          Keeper(playerId: people[0]),
          Keeper(playerId: people[2]),
        ]);
        final r = (await endpoints.keeper.reports(
          riya,
        )).firstWhere((r) => r.sittingId == t.sittingId);
        await expectLater(
          endpoints.keeper.who(riya, r.id, ''),
          refuses('empty'),
        );
        expect(
          await endpoints.keeper.who(
            riya,
            r.id,
            'To see if it happened before',
          ),
          contains('P1'),
        );
        expect(await endpoints.keeper.decide(riya, r.id, 'close'), isFalse);
        expect(await endpoints.keeper.decide(riya, r.id, 'close'), isFalse);
        await endpoints.sitting.join(kabir, t.code);
        expect(await endpoints.keeper.decide(zoya, r.id, 'close'), isTrue);
        await expectLater(
          endpoints.sitting.join(kabir, t.code),
          refuses('resting'),
        );

        // A World topic takes two keepers as well.
        final world = TopicCard(
          text: 'How do two towns share one bridge?',
          size: TopicSize.world,
          affected: [],
          done: '',
        );
        Future<TopicState> live(TestSessionBuilder s) async =>
            (await endpoints.keeper.saveTopic(s, world, TopicState.live)).state;
        expect(await live(riya), TopicState.waiting);
        expect(await live(riya), TopicState.waiting);
        expect(await live(zoya), TopicState.live);
        expect((await endpoints.keeper.tonight(riya)).tables, greaterThan(0));

        // Blocked people never meet again.
        await endpoints.safety.block(zoya, people[0]);
        await expectLater(
          endpoints.sitting.join(zoya, t.code),
          refuses('table_not_found'),
        );
        expect(
          (await endpoints.open.tables(
            zoya,
          )).any((p) => p.sittingId == t.sittingId),
          isFalse,
        );
        await endpoints.sitting.leave(riya, t.sittingId);
      });

      test('when a gift code is used then it opens once per person', () async {
        final riya = as(24), kabir = as(25);
        final me = await endpoints.account.guest(riya, 'Riya', 2, true);
        await endpoints.account.guest(kabir, 'Kabir', 3, true);
        final db = sessionBuilder.build();
        await Keeper.db.insert(db, [Keeper(playerId: me.id!)]);
        final gift = await endpoints.keeper.makeGift(riya, 'pass', 1);

        await endpoints.keeper.setSwitch(riya, 'passes', true);
        final deep = Rules(pace: Pace.deep);
        await expectLater(
          endpoints.sitting.open(riya, deep),
          refuses('needs_pass'),
        );
        expect((await endpoints.shop.deck(riya, 'deck:love')).cards.length, 3);
        await endpoints.shop.redeem(riya, gift.code.toLowerCase());
        await expectLater(
          endpoints.shop.redeem(riya, gift.code),
          refuses('code_not_found'),
        );
        await expectLater(
          endpoints.shop.redeem(kabir, gift.code),
          refuses('code_not_found'),
        );
        final pass = (await endpoints.shop.list(
          riya,
        )).firstWhere((i) => i.sku == 'pass');
        expect((pass.owned, pass.left), (true, 12));
        expect((await endpoints.shop.deck(riya, 'deck:love')).cards.length, 20);
        final t = await endpoints.sitting.open(riya, deep);
        await endpoints.sitting.leave(riya, t.sittingId);
        await expectLater(
          endpoints.shop.use(riya, 'marble'),
          refuses('needs_pass'),
        );
        await endpoints.keeper.setSwitch(riya, 'passes', false);
      });

      test(
        'when they sit down then everyone sees it, and the plan is kept',
        () async {
          final riya = as(1), kabir = as(2), zoya = as(3);
          await expectLater(
            endpoints.account.guest(riya, 'Riya', 2, false),
            refuses('adults_only'),
          );
          await endpoints.account.guest(riya, 'Riya', 2, true);
          await endpoints.account.guest(kabir, 'Kabir', 3, true);
          await endpoints.account.guest(zoya, 'Zoya', 5, true);

          final t = await endpoints.sitting.open(riya, Rules(pace: Pace.demo));
          final id = t.sittingId;
          final views = <TableEvent>[];
          final screen = <TableEvent>[];
          final a = endpoints.sitting.watch(riya, id).listen(views.add);

          final pair = await endpoints.screen.pair(sessionBuilder);
          final b = endpoints.screen
              .watch(sessionBuilder, pair.token)
              .listen(screen.add);
          await endpoints.screen.claim(riya, pair.code, id);
          await expectLater(
            endpoints.screen.claim(riya, pair.code, id),
            refuses('table_not_found'),
          );

          expect(
            (await endpoints.sitting.peek(kabir, t.code)).people,
            hasLength(1),
          );
          await expectLater(
            endpoints.sitting.peek(kabir, '0000'),
            refuses('table_not_found'),
          );
          await endpoints.sitting.join(kabir, t.code);
          final c = endpoints.sitting.watch(kabir, id).listen((_) {});
          await Future<void>.delayed(const Duration(milliseconds: 300));
          expect(views.last.view!.seats.map((s) => s.nickname), [
            'Riya',
            'Kabir',
          ]);
          expect(screen.last.view!.seats, hasLength(2));
          expect(screen.last.view!.meId, isNull);

          await expectLater(
            endpoints.sitting.start(zoya, id),
            refuses('no_seat'),
          );
          await expectLater(
            endpoints.sitting.start(kabir, id),
            refuses('host_only'),
          );
          await endpoints.topic.propose(
            kabir,
            id,
            'Who gets the last samosa?',
            null,
            TopicSize.silly,
          );
          await endpoints.sitting.start(riya, id);
          await endpoints.sitting.ready(riya, id, true);
          await endpoints.sitting.ready(kabir, id, true);
          await endpoints.talk.type(
            riya,
            id,
            ChitKind.idea,
            'Cut it in two',
            null,
          );
          await Future<void>.delayed(const Duration(milliseconds: 500));
          final turn = views.last.view!.turn!;
          await endpoints.talk.pour(kabir, id, turn.id, 5);
          await Future<void>.delayed(const Duration(milliseconds: 100));
          expect(screen.last.view!.chits.single.warmth, 67);

          await c.cancel();
          await Future<void>.delayed(const Duration(milliseconds: 200));
          expect(
            views.last.view!.seats.last.online,
            isFalse,
            reason: 'a lost phone shows at once, on a quiet table too',
          );
          await a.cancel();
          await b.cancel();
          await endpoints.sitting.leave(kabir, id);
          await endpoints.sitting.leave(riya, id);
        },
      );

      setUpAll(
        () => AuthServices.set(
          tokenManagerBuilders: [JwtConfigFromPasswords()],
          identityProviderBuilders: [],
        ),
      );

      test(
        'when every author agrees then a plan is public, without names',
        () async {
          final a = as(5), b = as(6), c = as(7);
          final riya = await endpoints.account.guest(a, 'Riya', 2, true);
          final kabir = await endpoints.account.guest(b, 'Kabir', 3, true);
          await endpoints.account.guest(c, 'Zoya', 5, true);
          final t = await endpoints.sitting.open(a, Rules());
          SeatView seat(Player p) => SeatView(
            playerId: p.id!,
            nickname: p.nickname,
            person: p.person,
            host: false,
            online: true,
            turns: 0,
            notes: 0,
            ready: false,
            sealed: true,
          );
          final session = sessionBuilder.build();
          final plan = await Plan.db.insertRow(
            session,
            Plan(
              sittingId: t.sittingId,
              title: 'Phone free dinner',
              topic: TopicCard(
                text: 'Phones at dinner',
                size: TopicSize.home,
                affected: ['Us'],
                done: 'We talk',
              ),
              shape: PlanShape.steps,
              pieces: [
                PlanPiece(id: 2, kind: PieceKind.line, text: 'A basket'),
              ],
              chits: [],
              people: [seat(riya), seat(kabir)],
              points: [],
              asText: '1. A basket',
              sealed: true,
              agreedByAll: true,
              score: 40,
            ),
          );
          final id = plan.id!;
          await PlanMember.db.insert(session, [
            PlanMember(planId: id, playerId: riya.id!),
            PlanMember(planId: id, playerId: kabir.id!),
          ]);

          await endpoints.plan.show(a, id, true, false);
          await expectLater(
            endpoints.public.plan(sessionBuilder, id),
            refuses('plan_not_found'),
          );
          await expectLater(
            endpoints.plan.show(c, id, true, false),
            refuses('plan_not_found'),
          );
          await expectLater(
            endpoints.plan.remake(c, id, Pace.quick),
            refuses('plan_not_found'),
          );
          await endpoints.plan.show(b, id, true, true);
          final seen = await endpoints.public.plan(sessionBuilder, id);
          expect(seen.pieces.single.text, 'A basket');
          expect(seen.toString(), isNot(contains('Kabir')));

          final again = await endpoints.plan.remake(c, id, Pace.quick);
          expect([again.fix!.score, again.rules.kind], [40, TableKind.fixer]);
          expect(again.proposals.single.text, 'Phones at dinner');
          await endpoints.sitting.leave(c, again.sittingId);

          // Riya signs in on an account that has played before.
          final account = as(8);
          final before = await endpoints.account.guest(
            account,
            'Riya K',
            2,
            true,
          );
          final secret = await endpoints.account.carry(a);
          final after = await endpoints.account.bring(account, secret);
          expect(after.id, before.id);
          await expectLater(
            endpoints.account.bring(c, secret),
            refuses('nothing'),
          );
          expect(await endpoints.plan.mine(a), isEmpty);
          final moved = (await endpoints.plan.mine(account)).single;
          expect(moved.people.first.playerId, before.id);
          expect(moved.shown, isTrue);
          await endpoints.plan.show(account, id, false, true);
          await expectLater(
            endpoints.public.plan(sessionBuilder, id),
            refuses('plan_not_found'),
          );

          // Kabir leaves for good: the plan stays, the name does not.
          await endpoints.account.delete(b);
          expect(
            (await endpoints.plan.mine(account)).single.people.last.nickname,
            'A former guest',
          );
          // Nobody is left: the plan goes too.
          await endpoints.account.delete(account);
          expect(await Plan.db.findById(session, id), isNull);
          await endpoints.sitting.leave(a, t.sittingId);
        },
      );

      test('when a hall plays then nothing leaks before its time', () async {
        final host = as(9), group = [as(1), as(2), as(3), as(4)];
        await endpoints.account.guest(host, 'Teacher', 4, true);
        final players = [
          for (final (i, g) in group.indexed)
            await endpoints.account.guest(g, 'P$i', i + 1, true),
        ];
        final h = await endpoints.hall.open(
          host,
          'Phones at dinner',
          Pace.demo,
          null,
          null,
        );
        final screen = <TableEvent>[];
        final pair = await endpoints.screen.pair(sessionBuilder);
        final sub = endpoints.screen
            .watch(sessionBuilder, pair.token)
            .listen(screen.add);
        await expectLater(
          endpoints.screen.claimHall(group[0], pair.code, h.id),
          refuses('host_only'),
        );
        await endpoints.screen.claimHall(host, pair.code, h.id);

        // One code for everybody, on the same page as table codes.
        for (final g in group) {
          final peek = await endpoints.sitting.peek(g, h.code);
          expect(peek.hallId, h.id);
          await endpoints.hall.join(g, h.id);
        }
        await expectLater(
          endpoints.hall.seatEveryone(group[0], h.id),
          refuses('host_only'),
        );
        await endpoints.hall.seatEveryone(host, h.id);

        final tables = <int, int>{}; // player to table
        final sittings = <int, int>{}; // table to sitting
        for (final (i, g) in group.indexed) {
          final v = await endpoints.hall.join(g, h.id);
          expect(v.tables, hasLength(2));
          expect(v.people, hasLength(2), reason: 'only my own table');
          tables[i] = v.myTable!;
          final id = await endpoints.hall.sit(g, h.id);
          expect(sittings[v.myTable!] ??= id, id);
        }
        final first = group[0], id = sittings[tables[0]]!;
        await expectLater(
          endpoints.topic.propose(first, id, 'Other', null, TopicSize.silly),
          refuses('wrong_phase'),
        );
        await expectLater(
          endpoints.hall.next(host, h.id),
          refuses('wrong_phase'),
        );

        final session = sessionBuilder.build();
        for (final e in sittings.entries) {
          await Plan.db.insertRow(
            session,
            Plan(
              sittingId: e.value,
              title: 'Plan ${e.key}',
              topic: h.topic,
              shape: PlanShape.steps,
              pieces: [
                PlanPiece(id: 2, kind: PieceKind.line, text: 'A basket'),
              ],
              chits: [],
              people: [
                for (final (i, p) in players.indexed)
                  if (tables[i] == e.key)
                    SeatView(
                      playerId: p.id!,
                      nickname: p.nickname,
                      person: p.person,
                      host: false,
                      online: true,
                      turns: 2,
                      notes: 0,
                      ready: false,
                      sealed: true,
                    ),
              ],
              points: [],
              asText: '1. A basket',
              sealed: true,
              agreedByAll: true,
              score: 40 + e.key,
            ),
          );
        }
        Future<HallView> look(TestSessionBuilder g) =>
            endpoints.hall.watch(g, h.id).first;
        var v = await look(first);
        expect(v.tables.map((t) => t.done), [true, true]);
        expect(v.tables.map((t) => t.plan), [null, null]);

        await endpoints.hall.next(host, h.id);
        v = await look(first);
        expect(v.tables.every((t) => t.plan!.score == null), isTrue);
        expect(v.tables.every((t) => t.plan!.people.isEmpty), isTrue);
        await expectLater(
          endpoints.hall.pour(first, h.id, tables[0]!, 5),
          refuses('wrong_phase'),
        );
        final other = 3 - tables[0]!;
        await endpoints.hall.pour(first, h.id, other, 5);
        v = await look(first);
        expect(v.tables[other - 1].myPour, 5);
        expect(v.tables[other - 1].warmth, isNull);

        await endpoints.hall.next(host, h.id);
        v = await look(first);
        expect(v.tables[other - 1].plan!.score, 40 + other);
        expect(v.tables[other - 1].warmth, greaterThan(50));
        final report = await endpoints.hall.report(host, h.id);
        expect(report.even, [100, 100]);
        expect((report.people, report.spoke), (4, 4));

        await Future<void>.delayed(const Duration(milliseconds: 1300));
        expect(screen.last.hall!.stage, HallStage.scores);
        await endpoints.hall.next(host, h.id);
        await expectLater(look(first), refuses('table_not_found'));

        // The report outlives the hall, and only its host may read it.
        expect((await endpoints.hall.report(host, h.id)).people, 4);
        await expectLater(
          endpoints.hall.report(first, h.id),
          refuses('host_only'),
        );
        final soon = DateTime.now().add(const Duration(days: 3));
        final next = await endpoints.hall.open(
          host,
          'Exams at noon, or not?',
          Pace.quick,
          soon,
          30,
        );
        expect(
          (await endpoints.sitting.peek(first, next.code)).hallId,
          next.id,
        );
        final events = await endpoints.hall.events(host);
        expect((events.first.id, events.first.people), (next.id, 30));
        expect(events.firstWhere((e) => e.id == h.id).plans, 2);
        await endpoints.hall.cancel(host, next.id);
        await sub.cancel();
        for (final (i, g) in group.indexed) {
          await endpoints.sitting.leave(g, sittings[tables[i]]!);
        }
      });

      test('when a table calls a circle then only its people hear', () async {
        final a = as(1), b = as(2), c = as(3);
        for (final (i, g) in [a, b, c].indexed) {
          await endpoints.account.guest(g, 'C$i', i + 1, true);
        }
        final circle = await endpoints.circle.create(a, 'Hostel 5');
        await expectLater(
          endpoints.circle.join(b, 'NOPE00'),
          refuses('circle_not_found'),
        );
        final v = await endpoints.circle.join(b, circle.code.toLowerCase());
        expect(v.people.map((p) => p.nickname), ['C0', 'C1']);

        final t = await endpoints.sitting.open(a, Rules());
        await endpoints.sitting.join(c, t.code);
        await expectLater(
          endpoints.circle.call(c, circle.id, t.sittingId),
          refuses('circle_not_found'),
        );
        await endpoints.sitting.leave(c, t.sittingId);
        expect((await endpoints.circle.news(b)).tables, isEmpty);
        await endpoints.circle.call(a, circle.id, t.sittingId);
        expect((await endpoints.circle.news(b)).tables.single.code, t.code);
        expect((await endpoints.circle.news(c)).tables, isEmpty);
        expect((await endpoints.circle.news(a)).tables, isEmpty);

        await endpoints.sitting.leave(a, t.sittingId);
        expect((await endpoints.circle.news(b)).tables, isEmpty);
        await endpoints.circle.leave(a, circle.id);
        await endpoints.circle.leave(b, circle.id);
        await expectLater(
          endpoints.circle.join(c, circle.code),
          refuses('circle_not_found'),
        );
      });
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
