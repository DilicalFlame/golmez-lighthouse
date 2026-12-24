import 'dart:async';

import 'package:golmez_server/src/generated/protocol.dart';
import 'package:golmez_server/src/safety/stop_list.dart';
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
          '550e8400-e29b-41d4-a716-44665544000$n',
          {},
        ),
      );
      Matcher refuses(String code) =>
          throwsA(isA<TableException>().having((e) => e.code, 'code', code));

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
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
