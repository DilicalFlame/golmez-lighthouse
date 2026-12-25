import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'new_table.dart';
import 'plans.dart';

/// Every plan with stars is a small constellation. Tap one to open the plan.
class StarsPage extends ConsumerWidget {
  const StarsPage({super.key});

  static const _most = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(playerProvider).value!;
    final lit = [
      for (final p in ref.watch(plansProvider).value ?? const <Plan>[])
        if (p.stars > 0) p,
    ];
    return Page56(
      sky: Sky.starry,
      head: const Bar('YOUR SKY'),
      children: [
        Mid('${me.stars} star${me.stars == 1 ? '' : 's'}', F.hu, slab: true),
        Mid(
          lit.isEmpty
              ? 'Still dark. The first plan you seal lights it.'
              : 'Each plan is a constellation. Tap one.',
          F.sm,
          w: 700,
        ),
        const Gap(2),
        Builder(
          builder: (context) => Loop(
            const Duration(seconds: 5),
            (context, t) => Wrap(
              alignment: WrapAlignment.center,
              children: [
                for (final (i, p) in lit.take(_most).indexed)
                  _Constellation(p, t, i),
              ],
            ),
          ),
        ),
        if (lit.length > _most)
          Quiet(
            'And ${lit.length - _most} more on your shelf',
            () => Navigator.of(context).pop(),
          ),
        const Sc('How a star comes out'),
        Builder(
          builder: (context) => Row(
            spacing: context.u,
            children: [
              for (final (n, from) in const [(1, 50), (2, 70), (3, 85)])
                Expanded(
                  child: Pan(
                    pad: const EdgeInsets.symmetric(vertical: 1.4),
                    child: Column(
                      children: [
                        Art(12, 5, (p) => p.three(6, 2.5, 1.5, n)),
                        Tx.al('$from+', F.md),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const Gap(1),
        const Note(
          'One more when you tell us a plan worked in real life.',
          icon: FontAwesomeIcons.solidStar,
        ),
      ],
      foot: [Btn('LIGHT ANOTHER', () => go(context, const KindPage()))],
    );
  }
}

class _Constellation extends StatelessWidget {
  const _Constellation(this.p, this.t, this.i);
  final Plan p;
  final double t;
  final int i;
  @override
  Widget build(BuildContext context) {
    // The same plan always has the same shape in the sky.
    final r = Random(p.id ?? i);
    final spots = [
      for (var k = 0; k < p.stars; k++)
        Offset(
          23 * (k + 0.5) / p.stars + r.nextDouble() * 3 - 1.5,
          3.5 + r.nextDouble() * 7,
        ),
    ];
    return SizedBox(
      width: 23 * context.u,
      child: Tap(
        onTap: () => go(context, PlanPage(p)),
        label: '${p.title}, ${p.stars} stars',
        builder: (context, down) => Padding(
          padding: EdgeInsets.only(bottom: 1.6 * context.u),
          child: Column(
            children: [
              Art(23, 14, (d) {
                for (var k = 1; k < spots.length; k++) {
                  d.canvas.drawLine(
                    spots[k - 1],
                    spots[k],
                    d.line(h100, 0.25, 0.6),
                  );
                }
                for (final (k, o) in spots.indexed) {
                  final glow = 0.5 + 0.5 * sin(2 * pi * (t + k * 0.3 + i / 7));
                  d
                    ..circle(o.dx, o.dy, 3 + glow, h200, 0.12 + 0.1 * glow)
                    ..star(o.dx, o.dy, down ? 2.5 : 2, h400);
                }
              }),
              Tx(p.title, F.cap, lines: 1, align: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
