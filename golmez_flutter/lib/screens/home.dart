import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'circle.dart';
import 'decks.dart';
import 'learn.dart';
import 'new_table.dart';
import 'plans.dart';
import 'stars.dart';
import 'table_page.dart';
import 'topics.dart';
import 'you.dart';

/// Leaves everything else behind and shows the table.
void sitAt(BuildContext context, int sittingId) =>
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        settings: const RouteSettings(name: tableRoute),
        builder: (_) => Scaffold(body: TablePage(sittingId)),
      ),
      (r) => r.isFirst,
    );

/// The four places at the bottom of the screen.
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});
  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _at = 0;
  @override
  Widget build(BuildContext context) {
    final me = ref.watch(playerProvider).value!;
    tableLook = me.look;
    final nav = NavBar(_at, (i) => setState(() => _at = i));
    return switch (_at) {
      1 => PlansTab(nav),
      2 => DecksTab(nav),
      3 => YouTab(nav),
      _ => _TableTab(me, nav),
    };
  }
}

final todayProvider = FutureProvider<TopicCard>((ref) async {
  // The same card all day: one from the silly deck, by the date.
  final cards = await client.topic.cards(TopicSize.silly);
  final day = DateTime.now().difference(DateTime(2026)).inDays;
  return cards[day % cards.length];
});

class _TableTab extends ConsumerStatefulWidget {
  const _TableTab(this.me, this.nav);
  final Player me;
  final NavBar nav;
  @override
  ConsumerState<_TableTab> createState() => _TableTabState();
}

class _TableTabState extends ConsumerState<_TableTab> {
  /// Tapping the sun or the lamp shows the terrace at another hour.
  Sky? _hour;

  @override
  Widget build(BuildContext context) {
    final me = widget.me;
    final today = ref.watch(todayProvider).value;
    final first = me.stars == 0;
    final news = ref.watch(newsProvider).value;
    final chair = news?.tables.firstOrNull;
    final circle = ref.watch(circlesProvider).value?.firstOrNull;
    final friends = [...?circle?.people];
    final mine = friends.indexWhere(
      (p) => p.nickname == me.nickname && p.person == me.person,
    );
    if (mine >= 0) friends.removeAt(mine);
    // Whoever saved a chair sits right beside us.
    final host = chair?.people.where((p) => p.host).firstOrNull;
    friends.removeWhere((p) => chair != null && p.nickname == hostOf(chair));
    final taken = 1 + min(friends.length, 6) + (first || chair != null ? 1 : 0);
    final sky = _hour ?? skyNow();
    void start() => go(context, const KindPage());
    return Page56(
      sky: sky,
      floor: 31,
      scroll: false,
      nav: widget.nav,
      world: Terrace(
        hint: true,
        onEmpty: start,
        onChit: today == null
            ? null
            : () => go(context, KindPage(topic: today)),
        onLight: () {
          const hours = [Sky.dawn, Sky.sunny, Sky.sunset, Sky.starry];
          setState(
            () => _hour = hours[(hours.indexOf(sky) + 1) % hours.length],
          );
        },
        seats: [
          Sitter(
            me.person,
            me.nickname,
            says: const [
              'Pull up a chair!',
              'What shall we solve?',
              'The chai is getting cold.',
            ],
          ),
          if (first && chair == null)
            Sitter(
              0,
              'The monkey',
              invite: 'Never played?\nSit with me!',
              onTap: () => go(context, const LearnPage()),
            ),
          if (chair != null)
            Sitter(
              host?.person ?? 1,
              hostOf(chair),
              invite: 'I saved you a chair!',
              onTap: () => go(context, const InvitesPage()),
            ),
          for (final p in friends.take(6))
            Sitter(
              p.person,
              p.nickname,
              onTap: () => go(context, CirclePage(circle!)),
            ),
          // Always one free chair, so there is somebody to call.
          for (var i = taken; i < max(5, taken + 1) && i < 8; i++) null,
        ],
      ),
      children: [
        const Gap(1),
        Row(
          spacing: 1.5 * unitOf(context),
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Builder(
                  builder: (context) => Tap(
                    onTap: () => widget.nav.go(3),
                    label: '${me.nickname}. Your page',
                    builder: (_, _) => _Badge(me),
                  ),
                ),
              ),
            ),
            Builder(
              builder: (context) => Pan(
                label: '${me.stars} stars. Your sky',
                onTap: () => go(context, const StarsPage()),
                pad: const EdgeInsets.symmetric(horizontal: 2, vertical: 1.2),
                child: Row(
                  spacing: 1.6 * context.u,
                  children: [
                    Ic(FontAwesomeIcons.solidStar, F.bd, color: h600),
                    Tx.al('${me.stars}', F.sm),
                  ],
                ),
              ),
            ),
          ],
        ),
        const Gap(1),
        if (me.warning case final warning?)
          R(
            'Please read this',
            icon: FontAwesomeIcons.triangleExclamation,
            sub: warning,
            on: true,
            right: 'OK',
            onTap: () async {
              await client.account.heardWarning();
              await ref.read(playerProvider.notifier).refresh();
            },
          ),
        if (chair == null && !first && (news?.remakes.isNotEmpty ?? false))
          Builder(
            builder: (context) => Tap(
              onTap: () => go(context, const InvitesPage()),
              builder: (_, _) => Center(
                child: Plate(
                  '${news!.remakes.first.who} remade your plan!',
                  gold: true,
                ),
              ),
            ),
          ),
      ],
      foot: [
        // Today's topic is a chit lying on the terrace, not a card in a menu.
        if (!first && chair == null && today != null) ...[
          Builder(
            builder: (context) => Center(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Chit(
                    today.text,
                    w: 44,
                    h: 12,
                    onTap: () => go(context, KindPage(topic: today)),
                  ),
                  Positioned(
                    top: -3 * context.u,
                    child: const IgnorePointer(
                      child: Plate('TODAY', gold: true),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Gap(2),
        ],
        Builder(
          builder: (context) => Row(
            spacing: 2.5 * context.u,
            children: [
              Expanded(flex: 7, child: Btn('START A TABLE', start, h: 10)),
              Expanded(
                flex: 3,
                child: Btn.bone(
                  'JOIN',
                  () => go(context, const JoinPage()),
                  h: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.me);
  final Player me;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 1.2 * context.u,
    children: [
      Face(me.person, 4.4),
      Flexible(
        child: Pan(
          pad: const EdgeInsets.symmetric(horizontal: 2.4, vertical: 1.2),
          child: Tx(me.nickname, F.sm, lines: 1),
        ),
      ),
    ],
  );
}
