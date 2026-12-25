import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'hall.dart';
import 'home.dart';
import 'kinds.dart';
import 'make.dart';
import 'plans.dart';
import 'topics.dart';

/// Kinds of sitting. Each one changes a single rule of the Round Table.
class KindPage extends StatefulWidget {
  const KindPage({super.key, this.topic});
  final TopicCard? topic;
  @override
  State<KindPage> createState() => _KindPageState();
}

class _KindPageState extends State<KindPage> {
  TableKind _kind = TableKind.round;
  static const _all = [
    (
      TableKind.round,
      FontAwesomeIcons.circleDot,
      'Round Table',
      'Talk, pour, plan',
    ),
    (
      TableKind.debate,
      FontAwesomeIcons.bolt,
      'Sprint Debate',
      'Two sides, two minutes',
    ),
    (
      TableKind.hat,
      FontAwesomeIcons.hatWizard,
      'Hat Table',
      'Be somebody else',
    ),
    (
      TableKind.fixer,
      FontAwesomeIcons.wrench,
      'Fixer Table',
      'Mend a bad plan',
    ),
    (
      TableKind.silent,
      FontAwesomeIcons.microphoneSlash,
      'Silent Table',
      'Nobody speaks',
    ),
  ];

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('NEW TABLE'),
    children: [
      Builder(
        builder: (context) => Tiles([
          for (final (kind, icon, name, what) in _all)
            (
              icon: icon,
              name: name,
              sub: what,
              on: kind == _kind,
              onTap: () => setState(() => _kind = kind),
            ),
          (
            icon: FontAwesomeIcons.tableCellsLarge,
            name: 'Hall of Tables',
            sub: 'A class, up to 120',
            on: false,
            onTap: () => go(context, EventsPage(topic: widget.topic)),
          ),
        ]),
      ),
    ],
    foot: [
      Btn(
        'NEXT',
        () => go(context, switch (_kind) {
          TableKind.debate => const DebateTopicsPage(),
          TableKind.fixer => const BrokenPage(),
          _ => PacePage(topic: widget.topic, kind: _kind),
        }),
      ),
    ],
  );
}

/// Which plan shall we mend? The weakest of ours come first.
class BrokenPage extends ConsumerWidget {
  const BrokenPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mine = [
      for (final p in ref.watch(plansProvider).value ?? const <Plan>[])
        if (p.score != null && p.score! < 85 && p.pieces.length > 1) p,
    ]..sort((a, b) => a.score! - b.score!);
    return Page56(
      sky: Sky.sunset,
      head: const Bar('MEND WHICH PLAN?'),
      children: [
        R(
          'No phones, ever',
          icon: FontAwesomeIcons.wrench,
          sub: 'A broken one from us',
          right: '31',
          onTap: () => go(context, const PacePage(kind: TableKind.fixer)),
        ),
        if (mine.isNotEmpty) const Sc('From your shelf'),
        for (final p in mine.take(12))
          R(
            p.title,
            icon: shapes[p.shape]!.$1,
            sub: p.topic.text,
            right: '${p.score}',
            onTap: () =>
                go(context, PacePage(kind: TableKind.fixer, planId: p.id)),
          ),
      ],
    );
  }
}

class PacePage extends StatefulWidget {
  const PacePage({
    super.key,
    this.topic,
    this.kind = TableKind.round,
    this.planId,
  });
  final TopicCard? topic;
  final TableKind kind;

  /// The plan a Fixer Table mends. Null is the one we keep for that.
  final int? planId;
  @override
  State<PacePage> createState() => _PacePageState();
}

class _PacePageState extends State<PacePage> {
  Pace _pace = Pace.quick;
  static const _all = [
    (Pace.demo, 'Demo', '3 min', 'To show a friend', 0.08, 0.42, 0.72),
    (Pace.quick, 'Quick', '5 min', 'A tea break', 0.11, 0.38, 0.72),
    (Pace.full, 'Full', '16 min', 'The real thing', 0.09, 0.56, 0.92),
    (Pace.deep, 'Deep', '45 min', 'A serious problem', 0.06, 0.60, 0.96),
  ];

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('HOW LONG?'),
    children: [
      for (final (pace, name, time, what, a, b, c) in _all)
        Builder(
          builder: (context) => Padding(
            padding: EdgeInsets.only(bottom: 1.2 * context.u),
            child: Pan(
              color: _pace == pace ? h400 : c050,
              selected: _pace == pace,
              label: '$name, $time. $what',
              onTap: () => setState(() => _pace = pace),
              pad: const EdgeInsets.fromLTRB(3, 1.8, 3, 2.2),
              child: Builder(
                builder: (context) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 0.8 * context.u,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Tx.al(name, F.hd), Tx.al(time, F.md)],
                    ),
                    Tx(what, F.sm, w: 700, color: h800),
                    Art(40, 4.6, (p) {
                      p.box(0, 0, 40, 4.6, p.c.n900, r: 1);
                      var x = 0.4;
                      for (final (end, color) in [
                        (a, p.c.j200),
                        (b, h200),
                        (c, p.c.j400),
                        (1.0, c050),
                      ]) {
                        final to = 0.4 + 39.2 * end;
                        p.box(x, 0.4, to - x, 3.8, color);
                        x = to;
                      }
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      const Mid('think, talk, make, judge', F.cap),
    ],
    foot: [
      if (widget.kind == TableKind.fixer)
        Btn('OPEN THE TABLE', () async {
          final id = widget.planId;
          final t = id == null
              ? await client.sitting.open(
                  Rules(pace: _pace, kind: TableKind.fixer),
                )
              : await client.plan.remake(id, _pace);
          if (context.mounted) sitAt(context, t.sittingId);
        })
      else
        Btn(
          'NEXT',
          () => go(
            context,
            RulesPage(_pace, topic: widget.topic, kind: widget.kind),
          ),
        ),
    ],
  );
}

class RulesPage extends StatefulWidget {
  const RulesPage(
    this.pace, {
    super.key,
    this.topic,
    this.kind = TableKind.round,
  });
  final Pace pace;
  final TableKind kind;
  final TopicCard? topic;
  @override
  State<RulesPage> createState() => _RulesPageState();
}

class _RulesPageState extends State<RulesPage> {
  late int _turn = switch (widget.pace) {
    Pace.demo => 12,
    Pace.quick => 20,
    Pace.full => 45,
    Pace.deep => 90,
  };
  bool _typed = true, _tota = false, _open = false, _hosted = false;

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('HOUSE RULES'),
    children: [
      if (widget.kind != TableKind.silent) ...[
        const Sc('Longest turn'),
        Seg(
          {
            if (widget.pace == Pace.demo) 12: '12 s',
            20: '20 s',
            45: '45 s',
            if (widget.pace != Pace.demo) 90: '90 s',
          },
          _turn,
          (v) => setState(() => _turn = v),
        ),
        const Gap(3),
      ],
      R(
        'Who rated what is hidden',
        icon: FontAwesomeIcons.eyeSlash,
        sub: 'Always. Even from the host.',
        right: 'On',
        onTap: () => tell(
          context,
          'Always hidden',
          'The glass shows one number for everybody. Who poured what is '
              'forgotten the moment it fills, so nobody has to be polite.',
        ),
      ),
      if (widget.kind != TableKind.silent)
        Toggle(
          'Allow typed turns',
          'Same time, same points',
          FontAwesomeIcons.keyboard,
          _typed,
          () => setState(() => _typed = !_typed),
        ),
      Toggle(
        'AI seat: Tota',
        'Speaks only when asked',
        FontAwesomeIcons.robot,
        _tota,
        () => setState(() => _tota = !_tota),
      ),
      if (widget.kind == TableKind.round) ...[
        Toggle(
          'Open to strangers',
          'Anyone 18 or older may sit',
          FontAwesomeIcons.doorOpen,
          _open,
          () => setState(() => _open = !_open),
        ),
        Toggle(
          'With an audience',
          'Up to 100 pour and ask for a chair',
          FontAwesomeIcons.users,
          _hosted,
          () => setState(() => _hosted = !_hosted),
        ),
      ],
      R(
        'The judge',
        icon: FontAwesomeIcons.gavel,
        sub: 'Vakil Ullu, the owl',
        onTap: () => tell(
          context,
          'Vakil Ullu',
          'He reads the sealed plan twice, without knowing whose it is, gives '
              'six marks and asks one hard question. He never hears the talk.',
        ),
      ),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('CHOOSE A TOPIC', () async {
          final t = await client.sitting.open(
            Rules(
              pace: widget.pace,
              turnSeconds: _turn,
              allowTyped: _typed,
              tota: _tota,
              kind: widget.kind,
              open: _open,
              hosted: _hosted,
            ),
          );
          if (widget.topic case final topic?) {
            await client.topic.propose(
              t.sittingId,
              topic.text,
              null,
              topic.size,
            );
          }
          if (!context.mounted) return;
          final nav = Navigator.of(context);
          sitAt(context, t.sittingId);
          if (widget.topic == null) {
            nav.push(
              MaterialPageRoute<void>(
                builder: (_) => Scaffold(body: TopicsPage(t.sittingId)),
              ),
            );
          }
        }),
      ),
    ],
  );
}
