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

final _todayProvider = FutureProvider<TopicCard>((ref) async {
  // The same card all day: one from the silly deck, by the date.
  final cards = await client.topic.cards(TopicSize.silly);
  final day = DateTime.now().difference(DateTime(2026)).inDays;
  return cards[day % cards.length];
});

class _TableTab extends ConsumerWidget {
  const _TableTab(this.me, this.nav);
  final Player me;
  final Widget nav;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(_todayProvider).value;
    final first = me.stars == 0;
    final news = ref.watch(newsProvider).value;
    final chair = news?.tables.firstOrNull;
    return Page56(
      sky: skyNow(),
      floor: 46,
      back: (p) => p.light(28, 20, 4.4),
      nav: nav,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Badge(me),
            Builder(
              builder: (context) => Pan(
                label: '${me.stars} stars',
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
        if (chair != null || (news?.remakes.isNotEmpty ?? false))
          R(
            chair != null
                ? '${hostOf(chair)} saved you a chair'
                : '${news!.remakes.first.who} remade your plan',
            icon: chair != null
                ? FontAwesomeIcons.chair
                : FontAwesomeIcons.arrowRotateRight,
            sub: chair != null ? chair.topic : news!.remakes.first.title,
            on: chair != null,
            rightWidget: chevron,
            onTap: () => go(context, const InvitesPage()),
          ),
        Scene(
          68,
          children: [
            Positioned.fill(
              child: Loop(
                const Duration(seconds: 4),
                (_, t) => Art(56, 68, (p) {
                  p
                    ..sit(
                      28,
                      58,
                      20,
                      [me.person],
                      6,
                      pose: first ? Pose.stand : Pose.cheer,
                      bob: t,
                    )
                    ..slip(20, 59, 5, c050, 10)
                    ..chai(38, 57, 1.8, 3);
                }),
              ),
            ),
            Positioned(
              left: 5 * unitOf(context),
              right: 5 * unitOf(context),
              top: 13 * unitOf(context),
              child: first || today == null
                  ? const Bubble(
                      'An empty chair! Call one friend. Two is enough.',
                    )
                  : TopicPan(
                      today.text,
                      ribbon: "TODAY'S TOPIC",
                      onTap: () => go(context, KindPage(topic: today)),
                    ),
            ),
          ],
        ),
      ],
      foot: [
        if (first)
          Quiet(
            'Learn it in forty seconds',
            () => go(context, const LearnPage()),
          ),
        Builder(
          builder: (context) => Row(
            spacing: 2.5 * context.u,
            children: [
              Expanded(
                flex: 7,
                child: Btn(
                  'START A TABLE',
                  () => go(context, const KindPage()),
                  h: 10,
                ),
              ),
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
    spacing: 1.2 * context.u,
    children: [
      Face(me.person, 4.4),
      Pan(
        pad: const EdgeInsets.symmetric(horizontal: 2.4, vertical: 1.2),
        child: Tx(me.nickname, F.sm),
      ),
    ],
  );
}
