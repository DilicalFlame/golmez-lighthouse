import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'card.dart';
import 'make.dart' show shapes;
import 'new_table.dart';
import 'plans.dart';

final weekProvider = FutureProvider.autoDispose<List<WeekPlan>>(
  (ref) => client.plan.week(),
);
final problemsProvider = FutureProvider.autoDispose<List<ProblemView>>(
  (ref) => client.problem.list(),
);

/// Public plans get chai from everyone. The warmest is the plan of the week.
class WeekPage extends ConsumerWidget {
  const WeekPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(weekProvider);
    final list = all.value ?? const <WeekPlan>[];
    final first = list.firstOrNull;
    return Page56(
      sky: Sky.starry,
      floor: 34,
      back: (p) => p.rays(28, 44, 70),
      head: const Bar('PLAN OF THE WEEK'),
      children: [
        if (all.hasError)
          R(
            'The plans did not load',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(weekProvider),
          )
        else if (first == null && !all.isLoading) ...[
          const Gap(20),
          const Mid('No plan yet this week', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'Make one of yours public. The owl lets in 70 and above.',
            F.bd,
            w: 700,
          ),
        ],
        if (first != null) ...[
          const Gap(4),
          Center(child: Chit(first.plan.title, w: 44, h: 16)),
          const Gap(3),
          Mid(
            first.warmth == null
                ? 'Three glasses decide. ${first.pours} so far.'
                : '${first.warmth} from ${first.pours} people',
            F.md,
            slab: true,
          ),
          const Gap(3),
          for (final (i, w) in list.indexed)
            R(
              w.plan.title,
              icon: shapes[w.plan.shape]!.$1,
              sub: w.plan.topic.text,
              right: w.warmth == null ? 'New' : '${w.warmth}',
              on: i == 0,
              onTap: () => go(context, PourPlanPage(w)),
            ),
        ],
      ],
      foot: [
        if (first != null)
          Btn(
            first.mine ? 'SEE THE PLAN' : 'POUR FOR THIS',
            () => go(context, PourPlanPage(first)),
          ),
      ],
    );
  }
}

class PourPlanPage extends ConsumerStatefulWidget {
  const PourPlanPage(this.w, {super.key});
  final WeekPlan w;
  @override
  ConsumerState<PourPlanPage> createState() => _PourPlanPageState();
}

class _PourPlanPageState extends ConsumerState<PourPlanPage> {
  late int? _value = widget.w.myPour;
  @override
  Widget build(BuildContext context) {
    final p = widget.w.plan;
    return Page56(
      sky: Sky.starry,
      head: const Bar('A PLAN'),
      children: [
        SizedBox(
          height: 58 * unitOf(context),
          child: Builder(
            builder: (_) => PlanSheet(
              title: p.title,
              shape: p.shape,
              pieces: p.pieces,
              stars: p.stars,
            ),
          ),
        ),
        Mid(p.topic.text, F.sm, w: 700),
        const Gap(2),
        if (widget.w.mine)
          const Mid('Your own plan. Others pour for it.', F.bd)
        else ...[
          const Mid('How warm is this plan?', F.bd, slab: true),
          const Gap(2),
          Five(_value, (n) => setState(() => _value = n)),
          const Gap(1),
          const Mid('Nobody sees what you poured.', F.cap, w: 700),
        ],
      ],
      foot: [
        if (!widget.w.mine)
          Btn(
            'POUR',
            _value == null
                ? null
                : () async {
                    await client.plan.pourPublic(p.id!, _value!);
                    ref.invalidate(weekProvider);
                    if (context.mounted) Navigator.of(context).pop();
                  },
          ),
      ],
    );
  }
}

String _until(DateTime t) {
  final d = t.difference(DateTime.now());
  return d.isNegative
      ? 'Closed'
      : d.inHours < 48
      ? 'Closes in ${d.inHours} h'
      : 'Closes in ${d.inDays} days';
}

/// Problems somebody outside has asked for help with.
class ProblemsPage extends ConsumerWidget {
  const ProblemsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(problemsProvider);
    return Page56(
      sky: Sky.sunny,
      head: const Bar('REAL PROBLEMS'),
      children: [
        if (all.hasError)
          R(
            'The list did not load',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(problemsProvider),
          ),
        if (all.value?.isEmpty ?? false) ...[
          const Gap(16),
          const Mid('None right now', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'Colleges and towns will ask for help here.',
            F.bd,
            w: 700,
          ),
        ],
        for (final p in all.value ?? const <ProblemView>[])
          R(
            p.title,
            icon: p.winner == null
                ? FontAwesomeIcons.handshake
                : FontAwesomeIcons.trophy,
            sub:
                '${p.by}. ${p.winner == null ? _until(p.closesAt) : 'Decided'}',
            on: p.closesAt.isAfter(DateTime.now()),
            rightWidget: chevron,
            onTap: () => go(context, ProblemPage(p)),
          ),
      ],
    );
  }
}

class ProblemPage extends ConsumerWidget {
  const ProblemPage(this.shown, {super.key});
  final ProblemView shown;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p =
        ref
            .watch(problemsProvider)
            .value
            ?.where((x) => x.id == shown.id)
            .firstOrNull ??
        shown;
    final open = p.closesAt.isAfter(DateTime.now());
    final ours = [
      for (final x in ref.watch(plansProvider).value ?? const <Plan>[])
        if (x.sealed &&
            x.topic.text == p.title &&
            !p.mine.any((e) => e.plan.id == x.id))
          x,
    ];
    return Page56(
      sky: Sky.sunny,
      head: const Bar('REAL PROBLEM'),
      children: [
        Pan(
          color: h400,
          pad: const EdgeInsets.all(3.5),
          child: Builder(
            builder: (context) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2 * context.u,
              children: [
                Tx(p.by.toUpperCase(), F.cap, color: h800),
                Tx.al(p.title, F.hd),
                Tx.al(p.prize, F.md, color: context.c.j600),
              ],
            ),
          ),
        ),
        const Gap(2),
        if (p.winner case final w?) ...[
          R(
            w.title,
            icon: FontAwesomeIcons.trophy,
            sub: 'The plan that was chosen',
            on: true,
            rightWidget: chevron,
            onTap: () => go(
              context,
              CardPage(
                w.title,
                w.topic.text,
                w.shape,
                w.pieces,
                w.stars,
                w.score,
              ),
            ),
          ),
          const Sc('Why'),
          for (final r in p.reasons) Note(r),
        ] else ...[
          R(
            _until(p.closesAt),
            icon: FontAwesomeIcons.calendarWeek,
            sub: '${p.sent} plans have been sent',
          ),
          R(
            'Three people decide',
            icon: FontAwesomeIcons.userTie,
            sub: 'Names and reasons shown. The owl only sorts',
            rightWidget: chevron,
            onTap: () => go(context, const DecisionPage()),
          ),
          for (final e in p.mine)
            R(
              e.plan.title,
              icon: FontAwesomeIcons.paperPlane,
              sub: e.sent ? 'Sent' : '${e.agreed} of ${e.need} have agreed',
              rightWidget: chevron,
              onTap: () => go(context, SendPlanPage(p, e.plan, e)),
            ),
          if (open)
            for (final x in ours)
              R(
                x.title,
                icon: FontAwesomeIcons.paperPlane,
                sub: 'Send this plan of yours',
                rightWidget: chevron,
                onTap: () => go(context, SendPlanPage(p, x, null)),
              ),
        ],
      ],
      foot: [
        if (open)
          Btn(
            'TAKE IT TO A TABLE',
            () => go(
              context,
              PacePage(
                topic: TopicCard(
                  text: p.title,
                  size: TopicSize.campus,
                  affected: [],
                  done: '',
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class SendPlanPage extends ConsumerWidget {
  const SendPlanPage(this.p, this.plan, this.e, {super.key});
  final ProblemView p;
  final Plan plan;
  final EntryView? e;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yes = e?.iAgreed ?? false;
    final open = p.closesAt.isAfter(DateTime.now());
    Future<void> say(bool agree) async {
      final now = await client.problem.enter(p.id, plan.id!, agree);
      ref.invalidate(problemsProvider);
      if (!context.mounted) return;
      final sent = now.mine.any((x) => x.plan.id == plan.id && x.sent);
      toast(
        context,
        sent
            ? 'Sent. Good luck!'
            : agree
            ? 'Your yes is saved. Waiting for the others.'
            : 'Taken back.',
      );
      shut(context);
    }

    return Page56(
      sky: Sky.sunset,
      head: const Bar('SEND OUR PLAN'),
      children: [
        const Gap(3),
        Center(child: Chit(plan.title, w: 42, h: 14)),
        const Gap(4),
        const Line(
          FontAwesomeIcons.userGroup,
          'It goes when everyone who made it has agreed.',
        ),
        const Line(FontAwesomeIcons.scaleBalanced, 'If we win, we share.'),
        const Line(
          FontAwesomeIcons.earthAsia,
          'If we win, everyone sees the plan, without our names.',
        ),
        const Line(
          FontAwesomeIcons.lock,
          'What we said at the table is never sent.',
        ),
        if (e != null) ...[
          const Gap(1),
          Note(
            e!.sent
                ? 'All ${e!.need} agreed. It has been sent.'
                : '${e!.agreed} of ${e!.need} have agreed.',
          ),
        ],
      ],
      foot: [
        if (open)
          Builder(
            builder: (_) => yes
                ? Btn.bone('Take back my yes', () => say(false))
                : Btn('I AGREE', () => say(true)),
          ),
      ],
    );
  }
}

class DecisionPage extends StatelessWidget {
  const DecisionPage({super.key});
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.night,
    head: const Bar('THE DECISION'),
    children: [
      for (final (i, s) in const [
        'The owl sorts the plans that were sent',
        'Three people read them, without names',
        'Three votes for one plan decide',
        'Everyone reads who chose it, and why',
      ].indexed)
        R('${i + 1}. $s', on: i == 2, rightWidget: const SizedBox()),
      const Gap(1),
      const Note('An AI score alone never gives out a prize.'),
      const Gap(3),
      Center(
        child: Poke(
          Art(24, 20, (p) => p.owl(12, 19, 7.4)),
          says: owlSays,
          label: 'The owl',
        ),
      ),
    ],
  );
}
