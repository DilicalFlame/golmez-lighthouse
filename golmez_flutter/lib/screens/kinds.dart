import 'dart:math';

import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'home.dart';
import 'judge.dart';
import 'make.dart';
import 'table_page.dart';
import 'talk.dart';

/// Seconds left in this phase, or in this step of it.
Clock _clock(String name, TableView v, {bool step = false}) => Clock(
  name,
  v.secondsLeft(step ? v.stepEndsMs : v.endsMs),
  ((step ? v.stepEndsMs! - v.stepStartedMs! : v.endsMs! - v.startedMs)) / 1000,
  right: StopBtn(v),
);

// ------------------------------------------------------------------ silent

/// The line under a silent table: write, send, wait in the line.
class SilentLine extends StatefulWidget {
  const SilentLine(this.v, {super.key});
  final TableView v;
  @override
  State<SilentLine> createState() => _SilentLineState();
}

class _SilentLineState extends State<SilentLine> {
  final _text = TextEditingController();
  ChitKind _kind = ChitKind.idea;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Chips(kindNames, (k) => k == _kind, (k) => setState(() => _kind = k)),
      const Gap(1.4),
      Field(_text, max: 240, lines: 2, hint: 'Write your turn'),
      const Gap(1),
      ListenableBuilder(
        listenable: _text,
        builder: (context, _) => Btn(
          'PUT IT IN THE LINE',
          _text.text.trim().isEmpty
              ? null
              : () async {
                  await client.talk.type(
                    widget.v.sittingId,
                    _kind,
                    _text.text,
                    null,
                  );
                  _text.clear();
                },
        ),
      ),
    ],
  );
}

// ------------------------------------------------------------------ hats

/// Who I am today, and what I want without saying it.
class HatPage extends StatelessWidget {
  const HatPage(this.v, this.go, {super.key});
  final TableView v;
  final VoidCallback go;
  @override
  Widget build(BuildContext context) {
    final hat = v.myHat!, who = hat.who.toLowerCase();
    return Page56(
      sky: Sky.dawn,
      floor: 34,
      head: _clock('PUT ON YOUR HAT', v),
      back: (p) => p.rays(28, 54, 70),
      children: [
        const Gap(1),
        const Shout('TODAY YOU ARE', 13, color: c050),
        const Gap(1),
        Shout(hat.who.toUpperCase(), 17),
        const Gap(2),
        Center(
          child: Art(34, 32, (p) {
            who.contains('monkey')
                ? p.monkey(17, 31, 12)
                : RegExp(r'\bcat\b').hasMatch(who)
                ? p.cat(17, 31, 12)
                : p.guy(v.me!.person, 17, 31, 9, pose: Pose.cheer);
          }),
        ),
        const Gap(3),
        Note(hat.wish, icon: FontAwesomeIcons.userSecret),
        const Gap(1),
        const Mid('Only you can read this. Do not say it out loud.', F.cap),
      ],
      foot: [Btn('I AM ${hat.who.toUpperCase()}', go)],
    );
  }
}

// ------------------------------------------------------------------ fixer

/// The broken plan. Everybody taps the steps that look cracked.
class FixPage extends StatelessWidget {
  const FixPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final fix = v.fix!, ready = v.seats.where((s) => s.ready).length;
    final n = v.cracks.length;
    return Page56(
      sky: Sky.sunset,
      head: _clock('FIX THIS PLAN', v),
      children: [
        Mid(v.topic!.text, F.sm, w: 700),
        const Gap(2),
        Pan(
          pad: const EdgeInsets.fromLTRB(2.4, 3, 2.4, 2),
          child: Column(
            children: [
              Mid(fix.title, F.md, slab: true),
              const Gap(2),
              for (final (i, p) in numbered(fix.pieces).indexed)
                _CrackRow(v, i + 1, p),
            ],
          ),
        ),
        const Gap(3),
        if (fix.score != null)
          Mid('The owl gave this ${fix.score}', F.md, slab: true),
        const Gap(1),
        Mid(
          n == 0
              ? 'Tap every step that will not hold.'
              : '$n ${n == 1 ? 'step is' : 'steps are'} cracked. Lift the score.',
          F.sm,
          w: 700,
        ),
        if (fix.why case final why?) ...[
          const Gap(2),
          Note(why, icon: FontAwesomeIcons.gavel),
        ],
      ],
      foot: [
        Btn(
          v.me!.ready
              ? 'WAITING, $ready OF ${v.seats.length} READY'
              : 'START REPAIRS',
          v.me!.ready ? null : () => client.sitting.ready(v.sittingId, true),
        ),
      ],
    );
  }
}

class _CrackRow extends StatelessWidget {
  const _CrackRow(this.v, this.n, this.p);
  final TableView v;
  final int n;
  final PlanPiece p;
  @override
  Widget build(BuildContext context) {
    final mine = v.myCracks.contains(p.id), all = v.cracks['${p.id}'] ?? 0;
    return Tap(
      selected: mine,
      label: '$n. ${p.text}. $all say it is cracked',
      onTap: () => client.sitting.crack(v.sittingId, [
        for (final id in v.myCracks)
          if (id != p.id) id,
        if (!mine) p.id,
      ]),
      builder: (context, _) => Padding(
        padding: EdgeInsets.symmetric(vertical: 1.3 * context.u),
        child: Row(
          spacing: 2 * context.u,
          children: [
            CircleAvatar(
              radius: 2.7 * context.u,
              backgroundColor: context.c.j800,
              child: Tx.al('$n', F.sm, color: context.c.s400),
            ),
            Expanded(
              child: CustomPaint(
                foregroundPainter: all == 0
                    ? null
                    : _Crack(mine ? tBad : context.c.j400, context.u),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 1.6 * context.u),
                  child: Tx(p.text ?? '', F.sm),
                ),
              ),
            ),
            if (all > 0) Plate('$all', gold: mine),
          ],
        ),
      ),
    );
  }
}

class _Crack extends CustomPainter {
  _Crack(this.color, this.u);
  final Color color;
  final double u;
  @override
  void paint(Canvas canvas, Size s) {
    final path = Path()..moveTo(0, s.height - 0.6 * u);
    for (var x = 0.0, up = true; x < s.width; x += 2.4 * u, up = !up) {
      path.lineTo(
        min(x + 2.4 * u, s.width),
        s.height - (up ? 1.3 : 0.2) * u,
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.42 * u
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_Crack old) => old.color != color || old.u != u;
}

// ------------------------------------------------------------------ debate

extension Sides on TableView {
  bool get iDebate =>
      meId != null && (meId == debate!.aId || meId == debate!.bId);
  String sideName(int? id) => id == null ? 'Nobody yet' : nameOf(id);
}

/// What to argue about: this or that.
class DebateTopicsPage extends StatefulWidget {
  const DebateTopicsPage({super.key, this.sittingId});

  /// Null opens a new table.
  final int? sittingId;
  @override
  State<DebateTopicsPage> createState() => _DebateTopicsPageState();
}

class _DebateTopicsPageState extends State<DebateTopicsPage> {
  final _own = TextEditingController();
  final _all = client.topic.debates();

  @override
  void dispose() {
    _own.dispose();
    super.dispose();
  }

  Future<void> _take(BuildContext context, String text, TopicSize size) async {
    // A refused topic must not leave an empty table behind.
    var id = widget.sittingId;
    if (id != null) {
      await client.topic.propose(id, text, null, size);
      if (context.mounted) Navigator.of(context).pop();
      return;
    }
    id = (await client.sitting.open(
      Rules(kind: TableKind.debate),
    )).sittingId;
    try {
      await client.topic.propose(id, text, null, size);
    } catch (_) {
      await client.sitting.leave(id);
      rethrow;
    }
    if (context.mounted) sitAt(context, id);
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunny,
    head: const Bar('THIS OR THAT?'),
    children: [
      Field(_own, max: 80, hint: 'Tea first or biscuit first?'),
      const Gap(1.5),
      ListenableBuilder(
        listenable: _own,
        builder: (context, _) => Btn(
          'DEBATE THIS',
          _own.text.trim().isEmpty
              ? null
              : () => _take(context, _own.text, TopicSize.silly),
          h: 8,
        ),
      ),
      const Sc('Or one of these'),
      FutureBuilder(
        future: _all,
        builder: (context, s) => Column(
          children: [
            for (final t in s.data ?? const <TopicCard>[])
              R(
                t.text,
                icon: FontAwesomeIcons.bolt,
                rightWidget: chevron,
                onTap: () => _take(context, t.text, t.size),
              ),
            if (s.hasError)
              const Note('The deck did not open. Write your own above.'),
          ],
        ),
      ),
    ],
  );
}

/// Two chairs, two opinions. Tap one to sit on it.
class DebateSidesPage extends StatelessWidget {
  const DebateSidesPage(this.v, {super.key});
  final TableView v;

  @override
  Widget build(BuildContext context) {
    final d = v.debate!, plain = d.sideA == 'For';
    Widget side(bool a) {
      final id = a ? d.aId : d.bId;
      return Expanded(
        child: Tap(
          label: '${a ? d.sideA : d.sideB}: ${v.sideName(id)}',
          selected: id == v.meId && id != null,
          onTap: id == null || id == v.meId
              ? () => client.sitting.takeSide(v.sittingId, a)
              : null,
          builder: (context, _) => Column(
            children: [
              Art(24, 27, (p) {
                if (id == null) {
                  p
                    ..oval(12, 26, 7, 1.2, p.c.n900, 0.3)
                    ..box(6, 14, 12, 3, h600, r: 1)
                    ..box(7, 16, 1.6, 10, h800)
                    ..box(15.4, 16, 1.6, 10, h800)
                    ..box(6.6, 3, 10.8, 8, h400, r: 1.6);
                } else {
                  p.guy(v.seat(id)?.person ?? 1, 12, 26, 7.4, pose: Pose.cheer);
                }
              }),
              Plate(
                id == null ? 'SIT HERE' : v.sideName(id).toUpperCase(),
                gold: a,
              ),
              const Gap(1),
              Mid(a ? d.sideA : d.sideB, F.sm),
            ],
          ),
        ),
      );
    }

    return Page56(
      sky: Sky.sunny,
      floor: 46,
      head: _clock('TAKE A SIDE', v),
      back: (p) => p.light(28, 14, 5),
      children: [
        const Gap(5),
        if (plain)
          TopicPan(v.topic!.text)
        else ...[
          Shout(d.sideA.toUpperCase(), 12, color: c050),
          Shout('OR ${d.sideB.toUpperCase()}?', 12),
        ],
        const Gap(8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [side(true), const Shout('VS', 17), side(false)],
        ),
        const Gap(3),
        const Mid(
          'Thirty seconds each, then twenty to answer. If a chair stays empty, '
          'the table picks somebody.',
          F.sm,
          w: 700,
        ),
      ],
      foot: [
        if (v.iDebate)
          Btn(
            v.me!.ready ? 'WAITING FOR THE OTHER SIDE' : 'I AM READY',
            v.me!.ready ? null : () => client.sitting.ready(v.sittingId, true),
          )
        else
          const Btn('THE REST OF US WILL POUR', null),
      ],
    );
  }
}

/// Speaking, listening to the two, and pouring for both.
class DebateTalkPage extends StatelessWidget {
  const DebateTalkPage(this.v, this.caption, {super.key});
  final TableView v;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final d = v.debate!, n = d.words.length;
    if (v.step == TalkStep.pouring) {
      return v.iDebate || v.debatePoured
          ? Page56(
              sky: Sky.sunny,
              floor: 34,
              head: _clock('POURING', v, step: true),
              children: [
                Scene(
                  58,
                  draw: (p) => p
                    ..guy(v.seat(d.aId)?.person ?? 1, 14, 52, 7.4)
                    ..guy(v.seat(d.bId)?.person ?? 1, 42, 52, 7.4)
                    ..chai(28, 50, 7, 5.0 * v.pourCount / max(1, v.pourNeed)),
                ),
                Mid(
                  '${v.pourCount} of ${v.pourNeed} have poured',
                  F.ti,
                  slab: true,
                ),
              ],
            )
          : PourSidesPage(v);
    }
    final t = v.turn!;
    final mine = t.playerId == v.meId;
    final heard = [
      for (final w in d.words)
        if (w.isNotEmpty) w,
    ].lastOrNull;
    final extra = [
      if (heard != null) ...[
        Mid("${v.nameOf(n.isOdd ? d.aId : d.bId)}: last words", F.cap),
        Note(tailOf(heard, 110), icon: FontAwesomeIcons.reply),
      ],
    ];
    final name = n < 2 ? 'OPENING' : 'REPLY';
    if (mine) {
      return SpeakingPage(
        v,
        caption,
        key: ValueKey(t.id),
        clock: _clock(name, v, step: true),
        extra: extra,
        typed: true,
      );
    }
    final person = v.seat(t.playerId)?.person ?? 1;
    return Page56(
      sky: Sky.sunny,
      floor: 40,
      head: _clock(name, v, step: true),
      children: [
        const Gap(6),
        Center(
          child: Loop(
            const Duration(milliseconds: 600),
            (_, s) => Art(
              30,
              32,
              (p) => p.guy(person, 15, 31, 9, pose: Pose.speak, talk: s < 0.5),
            ),
          ),
        ),
        Center(
          child: Plate(
            '${v.nameOf(t.playerId)}: ${n.isEven ? d.sideA : d.sideB}'
                .toUpperCase(),
            gold: n.isEven,
          ),
        ),
        const Gap(3),
        Pan(
          pad: const EdgeInsets.all(3),
          child: Semantics(
            liveRegion: true,
            child: Tx(
              caption == null || caption!.isEmpty
                  ? 'Listen. You will pour for both sides.'
                  : tailOf(caption!, 130),
              F.bd,
            ),
          ),
        ),
        const Gap(2),
        ...extra,
      ],
      foot: [
        if (v.iDebate) const Btn('YOUR ANSWER COMES NEXT', null),
      ],
    );
  }
}

class PourSidesPage extends StatefulWidget {
  const PourSidesPage(this.v, {super.key});
  final TableView v;
  @override
  State<PourSidesPage> createState() => _PourSidesPageState();
}

class _PourSidesPageState extends State<PourSidesPage> {
  int? _a, _b;
  @override
  Widget build(BuildContext context) {
    final v = widget.v, d = v.debate!;
    return Page56(
      sky: Sky.sunny,
      head: _clock('POUR FOR BOTH', v, step: true),
      children: [
        for (final (id, side, value, set) in [
          (d.aId, d.sideA, _a, (int n) => _a = n),
          (d.bId, d.sideB, _b, (int n) => _b = n),
        ]) ...[
          R(v.nameOf(id), face: v.seat(id)?.person ?? 1, sub: side),
          Five(value, (n) => setState(() => set(n))),
          const Gap(3),
        ],
        const Mid('Who argued better? Not whom you agree with.', F.sm, w: 700),
        const Gap(1),
        const Mid('Nobody ever sees who poured what.', F.cap, w: 700),
      ],
      foot: [
        Btn(
          'POUR',
          _a == null || _b == null
              ? null
              : () => client.sitting.pourSides(v.sittingId, _a!, _b!),
        ),
      ],
    );
  }
}

/// Table and owl count half each. If one of them is silent, the other decides.
int? debateTotal(int? table, int? owl) => table == null
    ? owl
    : owl == null
    ? table
    : ((table + owl) / 2).round();

/// Who won, in words.
String debateWinner(TableView v) {
  final d = v.debate!;
  final a = debateTotal(d.tableA, d.owlA), b = debateTotal(d.tableB, d.owlB);
  if (a == null || b == null) return 'NOBODY HEARD IT';
  if (a == b) return 'A DRAW';
  final id = a > b ? d.aId : d.bId;
  final name = v.nameOf(id).toUpperCase();
  return name == 'YOU' ? 'YOU WIN' : '$name WINS';
}

class DebateScores extends StatelessWidget {
  const DebateScores(this.v, {super.key, this.big = 1});
  final TableView v;
  final double big;
  @override
  Widget build(BuildContext context) {
    final d = v.debate!;
    Widget cell(Widget child) => Expanded(child: Center(child: child));
    return Pan(
      pad: EdgeInsets.all(3 * big),
      child: Builder(
        builder: (context) => Column(
          spacing: 1.2 * big * context.u,
          children: [
            Row(
              children: [
                for (final id in [d.aId, d.bId])
                  cell(Tx.al(v.nameOf(id).toUpperCase(), F.sm * big, lines: 1)),
              ],
            ),
            for (final (name, a, b) in [
              ('Table', d.tableA, d.tableB),
              ('Owl', d.owlA, d.owlB),
              (
                'Half and half',
                debateTotal(d.tableA, d.owlA),
                debateTotal(d.tableB, d.owlB),
              ),
            ]) ...[
              Mid(name, F.cap * big, w: 700, color: context.soft),
              Row(
                children: [
                  cell(
                    Tx.al(a == null ? '·' : '$a', F.ti * big, color: h600),
                  ),
                  cell(
                    Tx.al(
                      b == null ? '·' : '$b',
                      F.ti * big,
                      color: context.c.j600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class DebateResultPage extends StatelessWidget {
  const DebateResultPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    floor: 34,
    back: (p) => p.rays(28, 44, 80),
    head: Bar(
      'THE END',
      left: const SizedBox(),
      right: StopBtn(v),
    ),
    children: [
      Mid(v.topic!.text, F.sm),
      const Gap(2),
      PopIn(child: Shout(debateWinner(v), 16)),
      const Gap(2),
      DebateScores(v),
      const Gap(3),
      if (v.debate!.line case final line?) ...[
        Bubble(line, tail: 0.1),
        Poke(
          Art(47, 14, (p) => p.owl(8, 13, 5.4)),
          says: owlSays,
          label: 'The owl',
        ),
      ] else
        const Note('The owl heard nothing, so only the table counts.'),
      const Gap(3),
      if (v.iHost)
        Quiet('Another debate', () => client.sitting.again(v.sittingId)),
      GoodNight(v.sittingId),
    ],
    foot: [
      if (v.iHost) ...[
        Btn('SWAP SIDES', () => client.sitting.swapSides(v.sittingId)),
        Btn.bone(
          'MAKE IT A ROUND TABLE',
          () => client.sitting.makeRound(v.sittingId),
        ),
      ] else
        Btn('${v.nameOf(v.hostId).toUpperCase()} CAN START ANOTHER', null),
    ],
  );
}
