import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'card.dart';
import 'home.dart';
import 'table_page.dart';
import 'new_table.dart';

final circlesProvider = FutureProvider<List<CircleView>>((ref) async {
  ref.watch(playerProvider);
  return client.circle.mine();
});

/// Friends who saved me a chair. Asked again every ten seconds while somebody
/// looks at the terrace.
final newsProvider = StreamProvider.autoDispose<News>((ref) async* {
  ref.watch(playerProvider);
  var on = true;
  ref.onDispose(() => on = false);
  while (on) {
    try {
      yield await client.circle.news();
    } catch (_) {
      // No line, no news. The next try may do better.
    }
    await Future<void>.delayed(const Duration(seconds: 10));
  }
});

String ago(DateTime t) {
  final d = DateTime.now().difference(t);
  return d.inDays > 0
      ? '${d.inDays}d'
      : d.inHours > 0
      ? '${d.inHours}h'
      : '${d.inMinutes.clamp(1, 59)}m';
}

String hostOf(SittingPeek t) =>
    t.people.where((p) => p.host).firstOrNull?.nickname ?? 'A friend';

class InvitesPage extends ConsumerWidget {
  const InvitesPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final news = ref.watch(newsProvider).value;
    final tables = news?.tables ?? const [], again = news?.remakes ?? const [];
    return Page56(
      sky: Sky.sunset,
      head: const Bar('INVITES'),
      children: [
        for (final t in tables) _Chair(t),
        for (final r in again)
          R(
            '${r.who} remade your plan',
            icon: FontAwesomeIcons.arrowRotateRight,
            sub: '${r.title}${r.score == null ? '' : ', ${r.score}'}',
            right: ago(r.at),
          ),
        if (news != null && tables.isEmpty && again.isEmpty) ...[
          const Gap(20),
          const Mid('No chair is waiting', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'When a friend calls your circle, their table shows here.',
            F.bd,
            w: 700,
          ),
        ],
      ],
    );
  }
}

class _Chair extends StatelessWidget {
  const _Chair(this.t);
  final SittingPeek t;
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 2 * context.u),
    child: Pan(
      color: h400,
      pad: const EdgeInsets.all(3.4),
      child: Builder(
        builder: (context) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 1.6 * context.u,
          children: [
            Tx.al('${hostOf(t)} saved you a chair', F.md),
            Tx(
              'Table ${t.code}: ${t.topic ?? 'no topic yet'}',
              F.sm,
              w: 700,
              color: h800,
            ),
            Wrap(
              spacing: context.u,
              children: [
                for (final p in t.people)
                  Face(p.person, 3.2, label: p.nickname),
              ],
            ),
            Btn(
              t.full ? 'ALL CHAIRS ARE TAKEN' : 'SIT DOWN',
              t.full
                  ? null
                  : () async {
                      await client.sitting.join(t.code);
                      if (context.mounted) sitAt(context, t.sittingId);
                    },
              kind: BtnKind.plum,
            ),
          ],
        ),
      ),
    ),
  );
}

// ---------------------------------------------------------------- circles

/// All my circles, and the way into another.
class CirclesPage extends ConsumerWidget {
  const CirclesPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final circles = ref.watch(circlesProvider);
    return Page56(
      sky: Sky.sunset,
      head: const Bar('CIRCLES'),
      children: [
        if (circles.hasError)
          R(
            'The circles did not load',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(circlesProvider),
          ),
        for (final c in circles.value ?? const <CircleView>[])
          R(
            c.name,
            icon: FontAwesomeIcons.users,
            sub: c.people.length == 1
                ? 'Only you'
                : '${c.people.length} people',
            rightWidget: chevron,
            onTap: () => go(context, CirclePage(c)),
          ),
        const Gap(1),
        const Note(
          'A circle is the same friends again: a topic every week, one shelf, '
          'and one tap to call them all.',
        ),
      ],
      foot: [
        Btn('MAKE A CIRCLE', () => _name(context, ref)),
        Btn.bone('I have a code', () => _code(context, ref)),
      ],
    );
  }

  Future<void> _name(BuildContext context, WidgetRef ref) => _ask(
    context,
    ref,
    'Name your circle',
    'Hostel 5',
    'MAKE IT',
    24,
    client.circle.create,
  );

  Future<void> _code(BuildContext context, WidgetRef ref) => _ask(
    context,
    ref,
    'Which circle?',
    'The six letters',
    'COME IN',
    6,
    client.circle.join,
  );

  Future<void> _ask(
    BuildContext context,
    WidgetRef ref,
    String title,
    String hint,
    String button,
    int max,
    Future<CircleView> Function(String) then,
  ) async {
    final c = await sheet<CircleView>(
      context,
      (context) => [
        Mid(title, F.ti, slab: true),
        const Gap(3),
        _Line(hint, button, max, then),
      ],
    );
    ref.invalidate(circlesProvider);
    if (c != null && context.mounted) await go(context, CirclePage(c));
  }
}

class _Line extends StatefulWidget {
  const _Line(this.hint, this.button, this.max, this.then);
  final String hint, button;
  final int max;
  final Future<CircleView> Function(String) then;
  @override
  State<_Line> createState() => _LineState();
}

class _LineState extends State<_Line> {
  final _text = TextEditingController();
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Field(_text, hint: widget.hint, max: widget.max, focus: true),
      const Gap(3),
      ListenableBuilder(
        listenable: _text,
        builder: (context, _) => Btn(
          widget.button,
          _text.text.trim().isEmpty
              ? null
              : () async {
                  final c = await widget.then(_text.text);
                  if (context.mounted) Navigator.of(context).pop(c);
                },
        ),
      ),
    ],
  );
}

class CirclePage extends ConsumerWidget {
  const CirclePage(this.c, {super.key});
  final CircleView c;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final some = c.people.take(5).toList(), n = c.people.length;
    return Page56(
      sky: Sky.sunset,
      floor: 28,
      head: Bar(c.name.toUpperCase()),
      children: [
        Center(
          child: Art(
            47,
            42,
            (p) => p.sit(23.5, 30, 22, [for (final x in some) x.person], 4.4),
            label: c.people.map((p) => p.nickname).join(', '),
          ),
        ),
        Mid(n == 1 ? 'Only you so far' : '$n people', F.sm, w: 700),
        const Gap(2),
        R(
          'This week: ${c.topic.text}',
          icon: FontAwesomeIcons.calendarWeek,
          sub: '${c.sat} of $n have sat',
          on: true,
          right: 'SIT',
          onTap: () => go(context, KindPage(topic: c.topic)),
        ),
        R(
          'Our shelf',
          icon: FontAwesomeIcons.diagramProject,
          sub: c.shelf.length == 1 ? '1 plan' : '${c.shelf.length} plans',
          rightWidget: chevron,
          onTap: () => go(context, _Shelf(c)),
        ),
        Builder(
          builder: (context) => R(
            'Leave the circle',
            icon: FontAwesomeIcons.doorOpen,
            onTap: () => sheet<void>(
              context,
              (context) => [
                Mid('Leave ${c.name}?', F.ti, slab: true),
                const Gap(2),
                const Mid('Your plans stay with you.', F.sm, w: 700),
                const Gap(3),
                Btn('STAY', () => shut(context)),
                Btn.bone('Leave quietly', () async {
                  final nav = Navigator.of(context);
                  await client.circle.leave(c.id);
                  ref.invalidate(circlesProvider);
                  nav.popUntil((r) => r.isFirst);
                }),
              ],
            ),
          ),
        ),
      ],
      foot: [
        Builder(
          builder: (context) => Btn('INVITE SOMEONE', () async {
            await Clipboard.setData(
              ClipboardData(
                text:
                    'Join our circle ${c.name} on Golmez: '
                    '${joinLink('').replaceAll('/t/', '')} '
                    'You, Circles, I have a code: ${c.code}',
              ),
            );
            if (context.mounted) {
              toast(context, 'Copied, with the code ${c.code}.');
            }
          }),
        ),
      ],
    );
  }
}

class _Shelf extends StatelessWidget {
  const _Shelf(this.c);
  final CircleView c;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunset,
    head: const Bar('OUR SHELF'),
    children: [
      for (final p in c.shelf)
        R(
          p.title,
          icon: FontAwesomeIcons.diagramProject,
          sub: p.topic.text,
          right: p.score == null ? null : '${p.score}',
          onTap: () => go(
            context,
            PublicPlan(p, () => Navigator.of(context).pop()),
          ),
        ),
      if (c.shelf.isEmpty) ...[
        const Gap(20),
        const Mid('An empty shelf', F.ti, slab: true),
        const Gap(2),
      ],
      const Note(
        'Here are the plans you helped to make, and those the others made '
        'public.',
      ),
    ],
  );
}
