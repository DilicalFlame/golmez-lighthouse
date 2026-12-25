import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'card.dart';
import 'hall.dart';
import 'make.dart';
import 'plans.dart';
import 'table_page.dart';
import 'talk.dart';

/// Vakil Ullu climbs the stairs, then reads.
class JudgingPage extends StatelessWidget {
  const JudgingPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final since = (serverNow() - v.startedMs) / 1000;
    if (since < 2.6) {
      return Page56(
        sky: Sky.night,
        back: (p) => p
          ..box(13, 26, 30, 70, p.c.n900)
          ..box(15, 28, 26, 68, h800)
          ..box(15, 28, 26, 68, h200, o: 0.35)
          ..owl(28, 91, 15),
        children: const [
          Gap(8),
          PopIn(child: Shout('KNOCK KNOCK', 15)),
          Gap(76),
          Mid('Someone is here to judge', F.md, slab: true),
        ],
      );
    }
    final boxes = v.debate == null
        ? [for (final p in numbered(v.pieces)) p.text ?? '']
        : [
            for (final w in v.debate!.words)
              if (w.isNotEmpty) tailOf(w, 60),
          ];
    const thoughts = [
      'Hmm. Let me put on my glasses.',
      'Who does this step?',
      'And what does the monkey get?',
      'What if it rains?',
      'Interesting.',
    ];
    final i = since ~/ 2.4;
    return Page56(
      sky: Sky.night,
      floor: 34,
      back: (p) => p
        ..light(28, 14, 5)
        ..owl(28, 72, 17),
      children: [
        const Gap(64),
        Center(
          child: Chit(
            boxes.isEmpty ? 'An empty page' : boxes[i % boxes.length],
            w: 38,
            h: 16,
            turn: 0,
            size: F.sm,
          ),
        ),
        const Gap(4),
        Builder(
          builder: (context) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 8 * context.u),
            child: Meter(since / 30),
          ),
        ),
        const Gap(3),
        Mid(
          v.topic?.size == TopicSize.silly || i % 5 != 2
              ? thoughts[i % 5]
              : 'Who is missing from this?',
          F.bd,
        ),
      ],
    );
  }
}

/// The owl did not answer in time, so the table pours for its own plan.
class OwnPourPage extends StatefulWidget {
  const OwnPourPage(this.v, {super.key});
  final TableView v;
  @override
  State<OwnPourPage> createState() => _OwnPourPageState();
}

class _OwnPourPageState extends State<OwnPourPage> {
  int? _value;
  bool _sent = false;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.night,
    floor: 34,
    back: (p) => p.owl(28, 58, 13, asleep: true),
    children: [
      const Gap(54),
      const Mid('The owl fell asleep', F.ti, slab: true),
      const Gap(2),
      const Mid(
        'Pour for your own plan. His score appears when he wakes.',
        F.bd,
        w: 700,
      ),
      const Gap(3),
      Five(_value, (n) => setState(() => _value = n)),
    ],
    foot: [
      Btn(
        _sent ? 'WAITING FOR THE OTHERS' : 'POUR FOR OUR PLAN',
        _value == null || _sent
            ? null
            : () async {
                await client.plan.pourOwn(widget.v.sittingId, _value!);
                if (mounted) setState(() => _sent = true);
              },
      ),
    ],
  );
}

const markNames = [
  'Would it work?',
  'Is anything missing?',
  'Fair to everyone?',
  'Worth the effort?',
  'Fresh thinking?',
  'What could go wrong?',
];
List<int> marksOf(Verdict x) => [
  x.works,
  x.complete,
  x.fair,
  x.effort,
  x.fresh,
  x.risks,
];
const _weights = {
  TopicSize.silly: 'Silly topic: fresh thinking counts for 35',
  TopicSize.home: 'Home topic: would it work counts for 25',
  TopicSize.campus: 'Campus topic: would it work counts for 25',
  TopicSize.world: 'World topic: naming the risks counts for 20',
};
String starWords(int n) =>
    const ['No star this time', 'One star!', 'Two stars!', 'Three stars!'][n];

/// Six marks as bars.
class Marks extends StatelessWidget {
  const Marks(this.x, {super.key});
  final Verdict x;
  @override
  Widget build(BuildContext context) => Pan(
    pad: const EdgeInsets.all(3),
    child: Builder(
      builder: (context) => Column(
        spacing: 2.6 * context.u,
        children: [
          for (final (i, m) in marksOf(x).indexed)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 0.8 * context.u,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Tx(markNames[i], F.sm, w: 700), Tx('$m', F.sm)],
                ),
                Meter(m / 100, h: 1.6, color: i < 4 ? h400 : context.c.j400),
              ],
            ),
        ],
      ),
    ),
  );
}

/// The owl's best and weakest box, by name.
class BestWeakest extends StatelessWidget {
  const BestWeakest(this.x, this.pieces, {super.key});
  final Verdict x;
  final List<PlanPiece> pieces;
  @override
  Widget build(BuildContext context) {
    final boxes = numbered(pieces);
    String text(Remark r) =>
        r.box <= boxes.length ? boxes[r.box - 1].text ?? '' : '';
    return Column(
      children: [
        if (x.best case final r?) ...[
          R(
            text(r),
            icon: FontAwesomeIcons.solidStar,
            on: true,
            rightWidget: const SizedBox(),
          ),
          Mid(r.why, F.sm, w: 700),
          const Gap(4),
        ],
        if (x.weakest case final r?) ...[
          R(text(r), icon: FontAwesomeIcons.exclamation),
          Mid(r.why, F.sm, w: 700),
          const Gap(4),
        ],
        if (x.missingPeople.isNotEmpty)
          Note(
            'Not in the plan: ${x.missingPeople.join(', ')}',
            icon: FontAwesomeIcons.userGroup,
          ),
      ],
    );
  }
}

/// Everything after the verdict, each person at their own speed.
class ResultPages extends ConsumerStatefulWidget {
  const ResultPages(this.v, {super.key});
  final TableView v;
  @override
  ConsumerState<ResultPages> createState() => _ResultPagesState();
}

class _ResultPagesState extends ConsumerState<ResultPages> {
  int _at = 0;
  TableView get v => widget.v;
  void _to(int i) => setState(() => _at = i);
  VoidCallback _next() =>
      () => _to(_at + 1);

  @override
  Widget build(BuildContext context) {
    final x = v.verdict;
    if (_at == 0) return x == null ? _noScore() : _score(x);
    if (_at < 4 && x == null) return _voice();
    return switch (_at) {
      1 => Page56(
        sky: Sky.starry,
        head: Bar('${x!.score} OUT OF 100', onLeft: () => _to(0)),
        children: [
          Marks(x),
          const Gap(2),
          Mid(_weights[v.topic!.size]!, F.cap),
        ],
        foot: [Btn('SHOW ME WHERE', _next())],
      ),
      2 => Page56(
        sky: Sky.starry,
        head: Bar('IN YOUR PLAN', onLeft: () => _to(1)),
        children: [
          BestWeakest(x!, v.pieces),
          const Gap(4),
          Center(
            child: Poke(
              Art(20, 20, (p) => p.owl(10, 19, 8)),
              says: owlSays,
              label: 'The owl',
            ),
          ),
        ],
        foot: [Btn('ONE LAST THING', _next())],
      ),
      3 => Page56(
        sky: Sky.starry,
        floor: 30,
        children: [
          const Gap(14),
          Center(
            child: Poke(
              Art(30, 30, (p) => p.owl(15, 29, 12.6)),
              says: owlSays,
              label: 'The owl',
            ),
          ),
          const Gap(1),
          Bubble(x!.question, tail: 0.45),
        ],
        foot: [Btn('WHO SHONE TONIGHT?', _next())],
      ),
      4 => _voice(),
      5 => _points(),
      6 => _everyone(),
      7 => Page56(
        sky: Sky.starry,
        scroll: false,
        head: Bar('OUR PLAN', onLeft: () => _to(6)),
        children: [
          Expanded(
            child: PlanSheet(
              title: titleOf(v.pieces),
              shape: v.shape ?? PlanShape.flowchart,
              pieces: v.pieces,
              stars: x?.stars ?? 0,
            ),
          ),
        ],
        foot: [
          Builder(
            builder: (context) => Btn(
              'SEND IT',
              () => go(
                context,
                CardPage(
                  titleOf(v.pieces),
                  v.topic!.text,
                  v.shape ?? PlanShape.flowchart,
                  v.pieces,
                  x?.stars ?? 0,
                  x?.score,
                ),
              ),
            ),
          ),
          Btn.bone('ONE MORE?', _next()),
        ],
      ),
      _ => _again(),
    };
  }

  Widget _score(Verdict x) => Page56(
    sky: Sky.starry,
    floor: 34,
    back: (p) => p.rays(28, 60, 80),
    children: [
      const Gap(8),
      Center(
        child: PopIn(
          ms: 900,
          child: Art(
            34,
            14,
            (p) => p.three(17, 7, 4.4, x.stars),
            label: '${x.stars} of three stars',
          ),
        ),
      ),
      TweenAnimationBuilder(
        tween: IntTween(begin: 0, end: x.score),
        duration: Duration(milliseconds: context.calm ? 0 : 1500),
        curve: Curves.easeOut,
        builder: (_, n, _) => Shout('$n', 60),
      ),
      const Gap(2),
      Mid(starWords(x.stars), F.md, slab: true),
      if (v.fix?.score case final old?) ...[
        const Gap(1),
        Mid(
          x.score > old
              ? 'It was $old. You lifted it by ${x.score - old}.'
              : 'It was $old. This one is hard to mend.',
          F.sm,
        ),
      ],
      if (!v.agreedByAll) ...[
        const Gap(1),
        const Mid('Not everyone agreed, and the owl was told.', F.sm, w: 700),
      ],
      const Gap(4),
      Bubble(x.line, tail: 0.1),
      Poke(
        Art(47, 20, (p) => p.owl(8, 19, 7.4)),
        says: owlSays,
        label: 'The owl',
      ),
      if (x.standIn)
        const Note('A stand-in judged this: no key is set for the real owl.'),
    ],
    foot: [Btn('WHY ${x.score}?', _next())],
  );

  Widget _noScore() => Page56(
    sky: Sky.night,
    floor: 34,
    back: (p) => p.owl(28, 60, 14, asleep: true),
    children: [
      const Gap(56),
      if (v.ownWarmth case final w?) ...[
        const Mid('Your own table says', F.bd),
        Shout('$w', 40),
      ] else
        const Mid('The owl fell asleep', F.ti, slab: true),
      const Gap(2),
      const Mid(
        'He is still reading. His score appears here when he wakes.',
        F.sm,
        w: 700,
      ),
    ],
    foot: [Btn('WHO SHONE TONIGHT?', () => _to(4))],
  );

  Widget _voice() {
    final best = v.points.where((p) => p.voice).toList();
    return Page56(
      sky: Sky.starry,
      floor: 46,
      back: (p) => p
        ..rays(28, 54, 80)
        ..light(28, 10, 5),
      children: [
        const Gap(24),
        if (best.isEmpty) ...[
          const Gap(20),
          const Mid('A quiet table. That happens.', F.ti, slab: true),
        ] else ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final b in best.take(3))
                Flexible(
                  child: Column(
                    children: [
                      FittedBox(
                        child: Builder(
                          builder: (context) => PopIn(
                            child: Art(best.length == 1 ? 34 : 20, 44, (p) {
                              final w = best.length == 1 ? 17.0 : 10.0;
                              final s = best.length == 1 ? 11.0 : 7.0;
                              p
                                ..guy(
                                  v.seat(b.playerId)?.person ?? 1,
                                  w,
                                  42,
                                  s,
                                  pose: Pose.cheer,
                                )
                                ..crown(w, 42 - s * 2.95, s * 0.46);
                            }),
                          ),
                        ),
                      ),
                      Plate(
                        v.nameOf(b.playerId).toUpperCase(),
                        gold: true,
                        size: F.bd,
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const Gap(3),
          Mid(
            best.length > 1 ? 'Voices of the Table' : 'Voice of the Table',
            F.ti,
            slab: true,
          ),
        ],
      ],
      foot: [Btn('MY POINTS', () => _to(5))],
    );
  }

  Widget _points() {
    final p = v.points.where((p) => p.playerId == v.meId).firstOrNull;
    return Page56(
      sky: Sky.starry,
      head: Bar('YOUR NIGHT', onLeft: () => _to(4)),
      children: [
        PopIn(child: Shout('${p?.total ?? 0}', 36)),
        const Gap(3),
        if (p != null) ...[
          if (p.chitWarmths.isNotEmpty)
            R(
              'Your warmest chits: ${p.chitWarmths.join(', ')}',
              icon: FontAwesomeIcons.mugHot,
              right: '+${p.chits}',
            ),
          if (p.inPlan > 0)
            R(
              p.inPlan == 5
                  ? 'One chit in the plan'
                  : '${p.inPlan ~/ 5} chits in the plan',
              icon: FontAwesomeIcons.diagramProject,
              right: '+${p.inPlan}',
            ),
          if (p.builds > 0)
            R(
              'Friends built on yours',
              icon: FontAwesomeIcons.link,
              right: '+${p.builds}',
            ),
          if (p.poured > 0)
            R(
              'You poured every time',
              icon: FontAwesomeIcons.circleCheck,
              right: '+${p.poured}',
            ),
          if (p.total == 0)
            const Note('Listening counts too. Next time, name one problem.'),
        ],
      ],
      foot: [Btn('EVERYONE', () => _to(6))],
    );
  }

  Widget _everyone() => Page56(
    sky: Sky.starry,
    head: Bar('THE TABLE', onLeft: () => _to(5)),
    children: [
      for (final (i, p) in v.points.indexed)
        R(
          '${i + 1}. ${v.nameOf(p.playerId)}',
          face: v.seat(p.playerId)?.person ?? 1,
          sub: [
            p.title,
            if (v.seat(p.playerId)?.hat case final h?) 'played ${h.who}',
          ].join(', '),
          right: '${p.total}',
          on: p.playerId == v.meId,
        ),
      const Gap(3),
      Center(
        child: Art(24, 9, (p) => p.three(12, 4.5, 3, v.verdict?.stars ?? 0)),
      ),
      const Gap(1),
      if (v.verdict case final x?)
        Mid(
          'Together: ${x.score}, ${starWords(x.stars).toLowerCase().replaceAll('!', '')}',
          F.sm,
        ),
    ],
    foot: [Btn('SEE THE PLAN', () => _to(7))],
  );

  Widget _again() => Page56(
    sky: Sky.starry,
    floor: 32,
    head: Bar('ONE MORE?', onLeft: () => _to(7)),
    children: [
      Round(
        60,
        r: 14.5,
        seats: sitters(v.seats),
        onTap: (i) => chairSheet(context, v, v.seats[i]),
        on: [chaiOn(0, 3, 4, 4)],
      ),
      const Mid('The chai is still hot', F.md, slab: true),
    ],
    foot: [
      if (v.hallId case final hall?)
        Btn('SEE THE OTHER PLANS', () => hallAt(context, hall))
      else if (v.iHost)
        Btn('NEW TOPIC, SAME TABLE', () => client.sitting.again(v.sittingId))
      else
        Btn('${v.nameOf(v.hostId).toUpperCase()} CAN START ANOTHER', null),
      GoodNight(v.sittingId),
    ],
  );
}

/// Leaves for the evening and goes home with the new stars.
class GoodNight extends StatelessWidget {
  const GoodNight(this.sittingId, {super.key});
  final int sittingId;
  @override
  Widget build(BuildContext context) => Btn.bone('GOOD NIGHT', () async {
    // Leaving takes this page away, so everything it needs is held first.
    final nav = Navigator.of(context);
    final all = ProviderScope.containerOf(context, listen: false);
    await client.sitting.leave(sittingId);
    all.read(playerProvider.notifier).refresh().ignore(); // new stars
    all.invalidate(plansProvider);
    nav.popUntil((r) => r.isFirst);
  });
}
