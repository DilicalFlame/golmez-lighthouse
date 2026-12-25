import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'hall.dart';
import 'judge.dart';
import 'kinds.dart';
import 'make.dart';
import 'table_page.dart';
import 'talk.dart';

/// The big screen, 180 by 101.25 millimetres of the design book. It has no
/// buttons and shows public things only.
class StagePage extends StatefulWidget {
  const StagePage({super.key});
  @override
  State<StagePage> createState() => _StagePageState();
}

class _StagePageState extends State<StagePage> {
  PairCode? _pair;
  Timer? _retry;

  @override
  void initState() {
    super.initState();
    _ask();
  }

  @override
  void dispose() {
    _retry?.cancel();
    super.dispose();
  }

  Future<void> _ask() async {
    try {
      final p = await client.screen.pair();
      if (mounted) setState(() => _pair = p);
    } catch (_) {
      if (mounted) _retry = Timer(const Duration(seconds: 3), _ask);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _pair;
    return p == null
        ? const Stage180(Sky.dawn, 58, [])
        : StageLive(p, () {
            setState(() => _pair = null);
            _ask();
          }, key: ValueKey(p.token));
  }
}

class StageLive extends ConsumerWidget {
  const StageLive(this.pair, this.again, {super.key});
  final PairCode pair;
  final VoidCallback again;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A table that ended, or a code nobody used: show a new code.
    ref.listen(screenProvider(pair.token), (_, l) {
      if (l.gone != null) again();
    });
    final link = ref.watch(screenProvider(pair.token));
    if (link.hall case final h?) return Ticking((_) => _hall(h));
    final v = link.view;
    if (v == null) return _pairing();
    return Ticking((context) => _show(v, link));
  }

  /// A hall: people arriving, then little tables, then the plans.
  Widget _hall(HallView v) {
    if (v.stage == HallStage.seating) {
      return Stage180(Sky.dawn, 50, [
        Sp(31, 38, _Scan(v.code)),
        Sp(112, 24, SizedBox2(100, Mid(v.topic.text, 15, slab: true))),
        Sp(
          112,
          62,
          SizedBox2(
            100,
            Builder(
              builder: (context) => Wrap(
                alignment: WrapAlignment.center,
                spacing: 2 * context.u,
                runSpacing: 2 * context.u,
                children: [
                  for (final p in v.people)
                    Face(p.person, v.count > 24 ? 3.4 : 5),
                ],
              ),
            ),
          ),
        ),
        Sp(31, 80, Plate('${v.count} ARE HERE', gold: true, size: 7)),
      ]);
    }
    // Up to four in one row, eight in two, fifteen in three smaller ones.
    List<(double, double, HallPeek)> spots(List<HallPeek> all) {
      if (all.length > 8) {
        return [
          for (final (i, t) in all.indexed)
            (90 + (i % 5 - 2) * 34, 30 + (i ~/ 5) * 25, t),
        ];
      }
      final top = all.length <= 4 ? all.length : (all.length / 2).ceil();
      return [
        for (final (i, t) in all.indexed)
          i < top
              ? (90 + (i - (top - 1) / 2) * 43, all.length <= 4 ? 54 : 35, t)
              : (90 + (i - top - (all.length - top - 1) / 2) * 43, 75, t),
      ];
    }

    if (v.stage == HallStage.working) {
      final small = v.tables.length > 4;
      final many = v.tables.length > 8, k = many ? 0.62 : 1.0;
      final r = small ? 9.0 * k : 14.0;
      return Stage180(Sky.sunny, 30, [
        Sp(90, 11, SizedBox2(166, Mid(v.topic.text, 13, slab: true))),
        for (final (x, y, t) in spots(v.tables)) ...[
          Sp(
            x,
            y,
            Art(43, 43, (p) {
              p.table(21.5, 21.5, r);
              for (final (i, id) in t.people.indexed) {
                final o = Pen.chair(21.5, 21.5, r * 1.33, i, t.people.length);
                p.face(id, o.dx, o.dy, r * 0.23);
              }
            }),
          ),
          Sp(x, y, Tx.al('${t.n}', small ? 16 * k : 24, color: brand.n800)),
          Sp(
            x,
            y + r * 1.33 + (small ? 5 * k : 8),
            Mid(hallWord(t), small ? 7 * k : 10, slab: true),
          ),
          Sp(
            x,
            y + r * 1.33 + (small ? 9 * k : 15),
            SizedBox2(30 * k, Meter(hallPart(t), h: small ? 2 : 3.6)),
          ),
        ],
        if (v.message case final m? when !small)
          Sp(90, 24, SizedBox2(150, Mid(m, 9))),
      ]);
    }
    final all = ranked(v), scores = v.stage == HallStage.scores;
    final small = all.length > 4;
    return Stage180(Sky.starry, 70, [
      Sp(90, 50, Art(180, 101, (p) => p.rays(90, 40, 140))),
      const Sp(90, 11, Shout('WHICH ONE WOULD YOU TRY?', 17, color: c050)),
      for (final (i, (x, y, t)) in spots(all).indexed)
        Sp(
          x,
          y,
          SizedBox2(
            all.length > 8 ? 32 : 39,
            Pan(
              color: scores && i == 0 ? h400 : c050,
              pad: EdgeInsets.symmetric(
                horizontal: 3,
                vertical: all.length > 8
                    ? 1.4
                    : small
                    ? 3
                    : 6,
              ),
              child: Builder(
                builder: (context) => Column(
                  spacing:
                      (all.length > 8
                          ? 0.6
                          : small
                          ? 1.6
                          : 4) *
                      context.u,
                  children: [
                    Tx.al(
                      t.plan!.title,
                      all.length > 8
                          ? 6
                          : small
                          ? 8
                          : 10,
                      align: TextAlign.center,
                      lines: 2,
                    ),
                    Tx('Table ${t.n}', 7, color: context.slate),
                    for (final (icon, n) in [
                      (
                        FontAwesomeIcons.mugHot,
                        scores ? '${t.warmth ?? '–'}' : '${t.pours} poured',
                      ),
                      if (scores)
                        (
                          FontAwesomeIcons.solidStar,
                          '${t.plan!.score ?? '–'}',
                        ),
                    ])
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 3 * context.u,
                        children: [
                          Ic(icon, small ? 8 : 12, color: h600),
                          Tx.al(n, scores ? (small ? 11 : 17) : 9),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
    ]);
  }

  Widget _pairing() => Stage180(Sky.dawn, 58, [
    Sp(
      90,
      50,
      Art(
        180,
        101,
        (p) => p
          ..light(90, 14, 9)
          ..owl(160, 94, 10)
          ..chai(24, 92, 9, 5),
      ),
    ),
    const Sp(32, 22, Shout('GOLMEZ', 22, color: c050)),
    Sp(
      90,
      47,
      Pan(
        pad: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Tx.al(pair.code, 54, color: brand.j800),
      ),
    ),
    const Sp(
      90,
      74,
      Mid('On your phone: Lobby, Big screen, then type this', 9.6),
    ),
  ]);

  static String _time(double left) {
    final s = left.ceil();
    return '${s ~/ 60}:${'${s % 60}'.padLeft(2, '0')}';
  }

  Widget _show(TableView v, Link link) {
    final left = v.secondsLeft(
      v.step != TalkStep.open && v.stepEndsMs != null ? v.stepEndsMs : v.endsMs,
    );
    final s = left.ceil();
    final clock = s >= 100 ? _time(left) : '$s';
    if (v.paused) {
      return const Stage180(Sky.gloomy, 58, [
        Sp(90, 40, Shout('PAUSED', 40, color: c050)),
      ]);
    }
    if (signOf(v) case (final title, final words)) {
      return Stage180(Sky.sunset, 40, [
        Sp(90, 40, SizedBox2(160, PopIn(child: Shout(title, 26, color: c050)))),
        Sp(90, 68, Mid(words, 13, slab: true)),
      ]);
    }
    if (v.debate != null && v.phase.index < Phase.judging.index ||
        v.debate != null && v.phase == Phase.result) {
      return _debate(v, link, clock);
    }
    return switch (v.phase) {
      Phase.lobby => Stage180(Sky.dawn, 50, [
        Sp(116, 58, _Ring(v, 24, 33, 7)),
        Sp(
          31,
          38,
          _Scan(v.code),
        ),
        if (v.proposals.isNotEmpty)
          Sp(
            116,
            58,
            Chit(v.proposals.first.text, w: 36, h: 15, size: 8, turn: -3),
          ),
        Sp(
          31,
          80,
          Plate('${v.seats.length} AT THE TABLE', gold: true, size: 7),
        ),
      ]),
      Phase.topic || Phase.think => Stage180(Sky.dawn, 64, [
        Sp(
          90,
          50,
          Art(180, 101, (p) {
            p.rays(90, 46, 140);
            if (v.topic!.size == TopicSize.silly) {
              p
                ..monkey(62, 98, 14)
                ..cat(118, 98, 14);
            }
          }),
        ),
        Sp(
          90,
          13,
          Shout(v.phase == Phase.think ? 'THINK ALONE' : "TODAY'S PROBLEM", 17),
        ),
        Sp(
          90,
          42,
          SizedBox2(
            112,
            Pan(
              pad: const EdgeInsets.all(6),
              child: Mid(v.topic!.text, 18, slab: true),
            ),
          ),
        ),
        Sp(
          90,
          76,
          Mid(
            v.phase == Phase.think
                ? '${v.seats.fold(0, (n, s) => n + s.notes)} notes in ${v.seats.length} heads. $s'
                : clock,
            13,
            slab: true,
          ),
        ),
      ]),
      Phase.talk =>
        v.step == TalkStep.answer && v.chit(v.turn?.chitId) != null
            ? _answer(v, v.chit(v.turn!.chitId)!)
            : _talk(v, link, clock),
      Phase.pick ||
      Phase.shape ||
      Phase.make ||
      Phase.seal => _make(v, link, clock),
      Phase.judging || Phase.ownPour => Stage180(Sky.night, 52, [
        Sp(
          90,
          50,
          Art(
            180,
            101,
            (p) => p
              ..light(90, 6, 9)
              ..owl(90, 92, 30, asleep: v.phase == Phase.ownPour),
          ),
        ),
        Sp(
          33,
          32,
          SizedBox2(
            50,
            Bubble(
              v.phase == Phase.ownPour
                  ? 'Pour for your own plan. I need a nap.'
                  : 'And who does this on a rainy day?',
              size: 10,
            ),
          ),
        ),
      ]),
      Phase.result => _result(v),
      Phase.closed => const Stage180(Sky.starry, 58, [
        Sp(90, 40, Shout('GOOD NIGHT', 34, color: c050)),
      ]),
    };
  }

  /// Two people, one table between them. The numbers come at the very end.
  Widget _debate(TableView v, Link link, String clock) {
    final d = v.debate!, over = v.phase == Phase.result;
    final n = d.words.length, talking = v.step == TalkStep.speaking;
    final said = talking && (link.caption?.isNotEmpty ?? false)
        ? link.caption!
        : d.words.lastOrNull ?? '';
    int face(int? id) => v.seat(id)?.person ?? 1;
    return Stage180(over ? Sky.starry : Sky.sunny, 50, [
      Sp(
        90,
        50,
        Art(180, 101, (p) {
          final a = !talking || n.isEven, b = !talking || n.isOdd;
          p
            ..rays(over ? 90 : (a ? 40 : 142), 50, 200)
            ..sideTable(91, 72, 22)
            ..guy(face(d.aId), 40, 80, a ? 15 : 10, talk: talking && a)
            ..guy(face(d.bId), 142, 80, b ? 15 : 10, talk: talking && b);
        }),
      ),
      Sp(
        40,
        88,
        Plate(
          '${v.sideName(d.aId)}: ${d.sideA}'.toUpperCase(),
          gold: true,
          size: 9,
        ),
      ),
      Sp(
        142,
        88,
        Plate('${v.sideName(d.bId)}: ${d.sideB}'.toUpperCase(), size: 9),
      ),
      if (over) ...[
        Sp(91, 12, Shout(debateWinner(v), 20)),
        Sp(91, 46, SizedBox2(50, DebateScores(v, big: 1.4))),
      ] else ...[
        if (v.phase == Phase.topic)
          Sp(91, 26, SizedBox2(76, Mid(v.topic!.text, 18, slab: true)))
        else if (v.step == TalkStep.pouring)
          Sp(
            91,
            30,
            Mid('${v.pourCount} of ${v.pourNeed}\nhave poured', 18, slab: true),
          )
        else if (said.isNotEmpty)
          Sp(
            91,
            34,
            SizedBox2(
              62,
              Pan(
                pad: const EdgeInsets.all(4),
                child: Tx(tailOf(said, 120), 9.4),
              ),
            ),
          ),
        Sp(166, 13, Mid(clock, 26, slab: true)),
      ],
    ]);
  }

  Widget _talk(TableView v, Link link, String clock) {
    final t = v.turn;
    final who = t == null ? null : v.seat(t.playerId);
    final recent = v.chits.length > 3
        ? v.chits.sublist(v.chits.length - 3)
        : v.chits;
    const spots = [(52.0, 52.0, -3.0), (42.0, 66.0, 6.0), (64.0, 65.0, -6.0)];
    final pouring = v.step == TalkStep.pouring;
    final words = pouring ? t?.text ?? link.caption ?? t?.words : link.caption;
    return Stage180(Sky.sunny, 40, [
      Sp(52, 56, _Ring(v, 25, 34, 7, talking: t?.playerId)),
      for (final (i, c) in recent.indexed)
        Sp(
          spots[i].$1,
          spots[i].$2,
          Chit(
            c.text,
            w: 26,
            h: 9,
            turn: spots[i].$3,
            size: 5.8,
            color: [h200, c050, h100][i],
          ),
        ),
      Sp(128, 13, SizedBox2(52, Meter(_part(v), h: 5))),
      Sp(164, 13, Mid(clock, 17, slab: true)),
      Sp(
        128,
        20,
        Builder(
          builder: (context) => Tx.al(
            v.step == TalkStep.bell
                ? 'THE TIME IS UP'
                : v.secondsLeft(v.endsMs) > 0
                ? 'THE TALK: ${_time(v.secondsLeft(v.endsMs))}'
                : 'THE LAST TURNS',
            7,
            color: context.glow,
          ),
        ),
      ),
      if (v.step == TalkStep.bell) ...[
        const Sp(138, 46, Mid('Has everyone said enough?', 14, slab: true)),
        Sp(
          138,
          64,
          Mid(
            '${v.moreCount} for one more minute\n${v.enoughCount} for the plan',
            10,
          ),
        ),
      ] else if (t != null)
        Sp(
          138,
          46,
          SizedBox2(
            72,
            Pan(
              pad: const EdgeInsets.all(4),
              child: Builder(
                builder: (context) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2 * context.u,
                  children: [
                    Row(
                      spacing: 3 * context.u,
                      children: [
                        if (who != null) Face(who.person, 4.6, talk: !pouring),
                        Tx.al(
                          t.byTota ? 'Tota, AI seat' : who?.nickname ?? '',
                          11,
                        ),
                      ],
                    ),
                    Tx(
                      words == null || words.isEmpty
                          ? (pouring ? 'How warm is this idea?' : '…')
                          : words.length > 150
                          ? '…${words.substring(words.length - 150)}'
                          : words,
                      10,
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
      else
        const Sp(138, 46, Mid('Who goes next?', 19, slab: true)),
      if (pouring)
        Sp(
          138,
          80,
          Mid('${v.pourCount} of ${v.pourNeed} have poured', 13, slab: true),
        ),
      if (!pouring && v.line.isNotEmpty)
        Sp(
          128,
          86,
          Builder(
            builder: (context) => Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 3 * context.u,
              children: [
                Tx('Next', 9.6, color: context.glow),
                for (final id in v.line.take(4))
                  if (v.seat(id) != null) Face(v.seat(id)!.person, 4.6),
              ],
            ),
          ),
        ),
    ]);
  }

  double _part(TableView v) => v.stepEndsMs != null && v.stepStartedMs != null
      ? v.secondsLeft(v.stepEndsMs) *
            1000 /
            max(1, v.stepEndsMs! - v.stepStartedMs!)
      : v.secondsLeft(v.endsMs) * 1000 / max(1, (v.endsMs ?? 0) - v.startedMs);

  Widget _answer(TableView v, ChitView c) => Stage180(Sky.sunny, 46, [
    Sp(
      90,
      50,
      Art(
        180,
        101,
        (p) => p
          ..rays(52, 50, 110)
          ..chai(44, 88, 34, (c.warmth ?? 50) / 20),
      ),
    ),
    Sp(118, 40, PopIn(child: Shout('${c.warmth ?? 50}', 84))),
    Sp(124, 72, Chit(c.text, w: 88, h: 18, size: 12)),
    Sp(
      124,
      92,
      Mid(
        "${c.byTota ? "Tota's" : "${v.nameOf(c.authorId)}'s"} idea. ${c.pours} poured.",
        9.6,
      ),
    ),
  ]);

  Widget _make(TableView v, Link link, String clock) {
    final making = v.phase == Phase.make || v.phase == Phase.seal;
    final tray = v.chits
        .where((c) => making ? c.inTray : true)
        .take(making ? 3 : 12)
        .toList();
    if (!making) {
      return Stage180(Sky.sunset, 40, [
        Sp(
          90,
          13,
          Shout(
            v.phase == Phase.pick ? 'KEEP THREE' : 'WHAT SHALL WE MAKE?',
            17,
            color: c050,
          ),
        ),
        for (final (i, c) in tray.indexed)
          Sp(
            32 + (i % 4) * 39,
            42 + (i ~/ 4) * 20,
            Chit(
              c.text,
              w: 36,
              h: 14,
              size: 6.4,
              turn: const [-3.0, 2.0, 4.0, -2.0][i % 4],
              color: [c050, h100, brand.j100][i % 3],
            ),
          ),
        Sp(164, 13, Mid(clock, 17, slab: true)),
        if (v.phase == Phase.shape)
          Sp(90, 92, Mid(shapeStand(v), 12, slab: true)),
      ]);
    }
    final list =
        v.shape != PlanShape.flowchart && v.shape != PlanShape.invention;
    return Stage180(Sky.sunset, 30, [
      Sp(67, 9, Mid(titleOf(v.pieces), 13, slab: true)),
      Sp(
        67,
        54,
        Builder(
          builder: (context) => SizedBox(
            width: 118 * context.u,
            height: 80 * context.u,
            child: list
                ? ListView(
                    children: [
                      for (final (i, p) in numbered(v.pieces).indexed)
                        Pan(
                          pad: const EdgeInsets.all(3),
                          child: Tx('${i + 1}. ${p.text}', 9),
                        ),
                    ],
                  )
                : PlanCanvas(
                    shape: v.shape ?? PlanShape.flowchart,
                    pieces: v.pieces,
                    size: 8,
                    boxW: 40,
                    names: {for (final s in v.seats) s.playerId: s.nickname},
                    holds: v.holds,
                    hands: link.hands,
                  ),
          ),
        ),
      ),
      if (v.phase == Phase.seal) ...[
        Sp(
          153,
          34,
          Mid(
            '${v.sealCount} of ${v.seats.length}\nhave sealed',
            13,
            slab: true,
          ),
        ),
      ] else ...[
        if (tray.isNotEmpty)
          Sp(
            153,
            18,
            Builder(
              builder: (context) => Tx.al('THE TRAY', 13, color: context.glow),
            ),
          ),
        for (final (i, c) in tray.indexed)
          Sp(
            153,
            32 + i * 17,
            Chit(
              c.text,
              w: 40,
              h: 12,
              size: 7,
              turn: const [3.0, -3.0, 2.0][i],
            ),
          ),
      ],
      Sp(153, 86, Mid(clock, 22, slab: true)),
    ]);
  }

  Widget _result(TableView v) {
    final x = v.verdict;
    final best = v.points.where((p) => p.voice).firstOrNull;
    final marks = x == null ? null : marksOf(x);
    final top = marks == null ? 0 : marks.indexOf(marks.reduce(max));
    return Stage180(Sky.starry, 66, [
      Sp(
        90,
        50,
        Art(180, 101, (p) {
          p.rays(56, 46, 140);
          if (x != null) p.three(56, 18, 6.4, x.stars);
          if (best != null) {
            p
              ..guy(
                v.seat(best.playerId)?.person ?? 1,
                140,
                80,
                12,
                pose: Pose.cheer,
              )
              ..crown(140, 45, 5.6);
          }
        }),
      ),
      Sp(56, 48, PopIn(child: Shout('${x?.score ?? v.ownWarmth ?? '?'}', 90))),
      Sp(56, 78, Mid(titleOf(v.pieces), 17, slab: true)),
      Sp(
        56,
        91,
        SizedBox2(
          96,
          Mid(
            x == null
                ? 'The owl is asleep. This is your own warmth.'
                : '${markNames[top]} ${marks![top]}. ${x.line}',
            8.6,
          ),
        ),
      ),
      if (best != null) ...[
        Sp(
          140,
          87,
          Plate(v.nameOf(best.playerId).toUpperCase(), gold: true, size: 8),
        ),
        const Sp(140, 95, Mid('Voice of the Table', 9.6)),
      ],
    ]);
  }
}

class _Ring extends StatelessWidget {
  const _Ring(this.v, this.r, this.ring, this.face, {this.talking});
  final TableView v;
  final double r, ring, face;
  final int? talking;
  @override
  Widget build(BuildContext context) {
    final d = 2 * (ring + face * 1.5);
    return Art(d, d, (p) {
      p.table(d / 2, d / 2, r);
      for (final (i, s) in v.seats.indexed) {
        final o = Pen.chair(d / 2, d / 2, ring, i, v.seats.length);
        if (s.playerId == talking) p.circle(o.dx, o.dy, face * 1.32, h400);
        p.face(s.person, o.dx, o.dy, face, talk: s.playerId == talking);
      }
    });
  }
}

/// [child] with its centre at (x, y) of the stage.
class Sp {
  const Sp(this.x, this.y, this.child);
  final double x, y;
  final Widget child;
}

/// The code to scan, and to type.
class _Scan extends StatelessWidget {
  const _Scan(this.code);
  final String code;
  @override
  Widget build(BuildContext context) => Pan(
    pad: const EdgeInsets.all(5),
    child: Builder(
      builder: (context) => Column(
        spacing: 2 * context.u,
        children: [
          SizedBox.square(
            dimension: 38 * context.u,
            child: QrImageView(
              data: joinLink(code),
              padding: EdgeInsets.zero,
            ),
          ),
          Tx.al(code.split('').join(' '), 15, color: context.c.j800),
        ],
      ),
    ),
  );
}

class SizedBox2 extends StatelessWidget {
  const SizedBox2(this.w, this.child, {super.key});
  final double w;
  final Widget child;
  @override
  Widget build(BuildContext context) =>
      SizedBox(width: w * context.u, child: child);
}

class Stage180 extends StatelessWidget {
  const Stage180(this.sky, this.floor, this.parts, {super.key});
  final Sky sky;
  final double floor;
  final List<Sp> parts;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = min(box.maxWidth / 180, box.maxHeight / 101.25);
      final x0 = (box.maxWidth - 180 * u) / 2,
          y0 = (box.maxHeight - 101.25 * u) / 2;
      return Mm(
        u: u,
        sky: sky,
        child: Builder(
          builder: (context) => Stack(
            children: [
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: context.calm ? 0 : 1200),
                  child: SizedBox.expand(
                    key: ValueKey((sky, floor)),
                    child: SkyBox(sky, floor + y0 / u, u),
                  ),
                ),
              ),
              for (final s in parts)
                Positioned(
                  left: x0 + s.x * u,
                  top: y0 + s.y * u,
                  child: FractionalTranslation(
                    translation: const Offset(-0.5, -0.5),
                    child: s.child,
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}
