import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'home.dart';
import 'topics.dart';

/// Kinds of sitting. Only the Round Table is open so far.
class KindPage extends StatelessWidget {
  const KindPage({super.key, this.topic});
  final TopicCard? topic;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('NEW TABLE'),
    children: [
      const R(
        'Round Table',
        icon: FontAwesomeIcons.circleDot,
        sub: 'Talk, rate, make a plan',
        on: true,
      ),
      for (final (icon, name, what) in const [
        (FontAwesomeIcons.bolt, 'Sprint Debate', 'Two sides, two minutes'),
        (
          FontAwesomeIcons.tableCellsLarge,
          'Hall of Tables',
          'Many tables, one topic',
        ),
        (FontAwesomeIcons.hatWizard, 'Hat Table', 'Everyone plays someone'),
        (FontAwesomeIcons.wrench, 'Fixer Table', 'Repair a broken plan'),
        (FontAwesomeIcons.microphoneSlash, 'Silent Table', 'Type only'),
      ])
        Opacity(
          opacity: 0.6,
          child: R(name, icon: icon, sub: what, right: 'Later'),
        ),
    ],
    foot: [Btn('NEXT', () => go(context, PacePage(topic: topic)))],
  );
}

class PacePage extends StatefulWidget {
  const PacePage({super.key, this.topic});
  final TopicCard? topic;
  @override
  State<PacePage> createState() => _PacePageState();
}

class _PacePageState extends State<PacePage> {
  Pace _pace = Pace.quick;
  static const _all = [
    (Pace.demo, 'Demo', '3 min', 'To show a friend', 0.08, 0.42, 0.72),
    (Pace.quick, 'Quick', '6 min', 'A tea break', 0.11, 0.38, 0.72),
    (Pace.full, 'Full', '17 min', 'The real thing', 0.09, 0.56, 0.92),
    (Pace.deep, 'Deep', '47 min', 'A serious problem', 0.06, 0.60, 0.96),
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
      Btn('NEXT', () => go(context, RulesPage(_pace, topic: widget.topic))),
    ],
  );
}

class RulesPage extends StatefulWidget {
  const RulesPage(this.pace, {super.key, this.topic});
  final Pace pace;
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
  bool _typed = true, _tota = false;

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('HOUSE RULES'),
    children: [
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
      const R(
        'Who rated what is hidden',
        icon: FontAwesomeIcons.eyeSlash,
        sub: 'Always. Even from the host.',
        right: 'On',
      ),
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
      const R(
        'The judge',
        icon: FontAwesomeIcons.gavel,
        sub: 'Vakil Ullu, the owl',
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
