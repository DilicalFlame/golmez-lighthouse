import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'card.dart';
import 'judge.dart';
import 'make.dart';
import 'new_table.dart';
import 'problems.dart';

final plansProvider = FutureProvider<List<Plan>>((ref) => client.plan.mine());

/// The finished plan: drawing or list, whichever its shape needs.
class PlanSheet extends StatelessWidget {
  const PlanSheet({
    super.key,
    required this.title,
    required this.shape,
    required this.pieces,
    this.stars = 0,
    this.whole = false,
  });
  final String title;
  final PlanShape shape;
  final List<PlanPiece> pieces;

  /// Null while the owl has not spoken.
  final int? stars;

  /// For a picture: nothing may be scrolled out of sight, so long plans are
  /// drawn smaller instead.
  final bool whole;

  Widget _scroll(List<Widget> children, {bool shrink = false}) => whole
      ? LayoutBuilder(
          builder: (_, box) => FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: SizedBox(
              // A long list gets wider lines first, then smaller ones.
              width:
                  box.maxWidth *
                  (children.length > 12
                      ? 2
                      : children.length > 6
                      ? 1.4
                      : 1),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        )
      : ListView(shrinkWrap: shrink, children: children);

  @override
  Widget build(BuildContext context) {
    final drawn = shape == PlanShape.flowchart || shape == PlanShape.invention;
    final boxes = numbered(pieces);
    final list = [
      for (final (i, p) in boxes.indexed)
        Padding(
          padding: EdgeInsets.only(bottom: 1.4 * context.u),
          child: Tx('${i + 1}. ${p.text}', F.sm, color: context.ink),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 1.6 * context.u,
      children: [
        Mid(title, F.md, slab: true),
        if (drawn) ...[
          Expanded(
            child: whole
                ? PlanCanvas(
                    shape: shape,
                    pieces: pieces,
                    size: F.cap,
                    boxW: 19,
                  )
                : _Closer(title, shape, pieces),
          ),
          if (shape == PlanShape.invention && list.isNotEmpty)
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 24 * context.u),
              child: _scroll(list, shrink: true),
            ),
        ] else
          Expanded(
            child: _scroll(
              [
                if (shape == PlanShape.poster)
                  PosterArt(boxes)
                else if (whole && boxes.length > 6)
                  ...list
                else
                  for (final (i, p) in boxes.indexed)
                    Pan(
                      pad: const EdgeInsets.fromLTRB(1.8, 1.6, 2, 1.6),
                      child: Row(
                        spacing: 2 * context.u,
                        children: [
                          Tx.al('${i + 1}', F.md, color: h600),
                          Expanded(
                            child: Tx(
                              p.text ?? '',
                              F.sm,
                              color: context.c.n800,
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        if (stars case final n?)
          Center(
            child: Art(
              20,
              7,
              (p) => p.three(10, 3.5, 2.4, n),
              label: '$n stars',
            ),
          ),
      ],
    );
  }
}

/// A drawing on a page: tap it to see it on the whole screen.
class _Closer extends StatelessWidget {
  const _Closer(this.title, this.shape, this.pieces);
  final String title;
  final PlanShape shape;
  final List<PlanPiece> pieces;
  @override
  Widget build(BuildContext context) {
    void open() => go(context, ZoomPage(title, shape, pieces));
    return Stack(
      fit: StackFit.expand,
      children: [
        // The button says it to a screen reader; the drawing keeps its words.
        GestureDetector(
          excludeFromSemantics: true,
          onTap: open,
          child: PlanCanvas(
            shape: shape,
            pieces: pieces,
            size: F.cap,
            boxW: 19,
          ),
        ),
        Positioned(
          right: 1.4 * context.u,
          bottom: 2.4 * context.u,
          child: Tap(
            onTap: open,
            label: 'See it larger',
            builder: (context, _) => Padding(
              padding: EdgeInsets.all(1.2 * context.u),
              child: Ic(
                FontAwesomeIcons.expand,
                F.md,
                color: context.c.j600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The whole plan. Pinch or scroll to come closer, drag to move.
class ZoomPage extends StatelessWidget {
  const ZoomPage(this.title, this.shape, this.pieces, {super.key});
  final String title;
  final PlanShape shape;
  final List<PlanPiece> pieces;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    scroll: false,
    head: const Bar('UP CLOSE'),
    children: [
      Mid(title, F.md, slab: true),
      const Gap(2),
      Expanded(
        child: InteractiveViewer(
          maxScale: 4,
          child: PlanCanvas(shape: shape, pieces: pieces),
        ),
      ),
      const Gap(2),
      const Mid('Pinch to come closer', F.cap, w: 700),
      const Gap(4),
    ],
  );
}

class PlansTab extends ConsumerStatefulWidget {
  const PlansTab(this.nav, {super.key});
  final Widget nav;
  @override
  ConsumerState<PlansTab> createState() => _PlansTabState();
}

class _PlansTabState extends ConsumerState<PlansTab> {
  int _only = 0;
  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(plansProvider);
    final none = plans.value?.isEmpty ?? false;
    final shown = [
      for (final p in plans.value ?? const <Plan>[])
        if (_only == 0 || (_only == 1) == (p.worked == 'worked')) p,
    ];
    return Page56(
      sky: Sky.starry,
      head: const Bar('PLANS', left: SizedBox()),
      nav: widget.nav,
      children: [
        // Somebody new has to learn what a plan is before they can want one.
        if (none) ...[
          const Gap(3),
          const Mid('No plans yet', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'A plan is what your table agrees to do about a problem.',
            F.bd,
            w: 700,
          ),
          const Gap(5),
          Builder(
            builder: (context) => Row(
              children: [
                for (final (icon, what) in const [
                  (FontAwesomeIcons.comments, 'Talk it over'),
                  (FontAwesomeIcons.diagramProject, 'Draw the plan'),
                  (FontAwesomeIcons.solidStar, 'Earn its stars'),
                ])
                  Expanded(
                    child: Column(
                      spacing: 1.4 * context.u,
                      children: [Pic(icon, 11), Mid(what, F.sm)],
                    ),
                  ),
              ],
            ),
          ),
          const Gap(7),
          const Sc('See what others made'),
        ] else ...[
          Chips(
            const {0: 'All', 1: 'Worked', 2: 'To try'},
            (i) => i == _only,
            (i) => setState(() => _only = i),
          ),
          const Gap(3),
        ],
        Tiles([
          (
            icon: FontAwesomeIcons.trophy,
            name: 'Plan of the week',
            sub: null,
            on: false,
            onTap: () => go(context, const WeekPage()),
          ),
          (
            icon: FontAwesomeIcons.handshake,
            name: 'Real problems',
            sub: null,
            on: false,
            onTap: () => go(context, const ProblemsPage()),
          ),
        ]),
        const Gap(2),
        if (plans.hasError)
          R(
            'The shelf did not open',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(plansProvider),
          )
        else if (shown.isEmpty && !none && !plans.isLoading) ...[
          const Gap(8),
          Mid(_only == 1 ? 'None has worked yet' : 'Nothing left to try', F.bd),
        ],
        for (final p in shown)
          Builder(
            builder: (context) => R(
              p.title,
              icon: shapes[p.shape]!.$1,
              sub: [
                shapes[p.shape]!.$2,
                if (p.score != null) '${p.score}',
                if (p.worked == 'worked') 'it worked',
              ].join(', '),
              rightWidget: Art(12, 5, (d) => d.three(6, 2.5, 1.6, p.stars)),
              onTap: () => go(context, PlanPage(p)),
            ),
          ),
      ],
      foot: [
        Builder(
          builder: (context) =>
              Btn('MAKE A PLAN', () => go(context, const KindPage())),
        ),
      ],
    );
  }
}

class PlanPage extends ConsumerWidget {
  const PlanPage(this.p, {super.key});
  final Plan p;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final old = DateTime.now().difference(p.createdAt).inDays >= 7;
    return Page56(
      sky: Sky.starry,
      head: Bar(
        'A PLAN',
        right: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.shareNodes,
            'Send this plan',
            () => go(
              context,
              CardPage(
                p.title,
                p.topic.text,
                p.shape,
                p.pieces,
                p.stars,
                p.score,
              ),
            ),
          ),
        ),
      ),
      children: [
        SizedBox(
          height: 66 * unitOf(context),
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
        if (p.worked == null)
          R(
            'Did it work?',
            icon: FontAwesomeIcons.check,
            sub: old
                ? 'You sealed this a week ago'
                : 'Tell us when you have tried it',
            on: old,
            rightWidget: const SizedBox(),
            onTap: () => go(context, WorkedPage(p)),
          )
        else
          R(
            const {
              'worked': 'It worked',
              'partly': 'It partly worked',
              'failed': 'It failed, and you said so',
              'never': 'Never tried',
            }[p.worked]!,
            icon: FontAwesomeIcons.solidStar,
          ),
        if (p.verdict != null)
          R(
            'What the owl said',
            icon: FontAwesomeIcons.gavel,
            sub: '${p.score} out of 100',
            onTap: () => go(context, _OwlPage(p)),
          ),
        R(
          'How we got here',
          icon: FontAwesomeIcons.comments,
          sub: '${p.chits.length} chits',
          onTap: () => go(context, TrailPage(p)),
        ),
        R(
          'Who can see it?',
          icon: p.shown ? FontAwesomeIcons.earthAsia : FontAwesomeIcons.lock,
          sub: p.shown ? 'Everyone with the link' : 'Only our table',
          onTap: () => go(context, WhoPage(p)),
        ),
        if (p.score != null && p.pieces.length > 1)
          R(
            'Remake it',
            icon: FontAwesomeIcons.wrench,
            sub: 'A new table lifts the score',
            onTap: () => go(context, RemakePage(p)),
          ),
      ],
      foot: [
        Btn(
          'SIT WITH THIS TOPIC AGAIN',
          () => go(context, KindPage(topic: p.topic)),
        ),
      ],
    );
  }
}

class _OwlPage extends StatelessWidget {
  const _OwlPage(this.p);
  final Plan p;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    head: Bar('${p.score} OUT OF 100'),
    children: [
      Marks(p.verdict!),
      const Gap(3),
      BestWeakest(p.verdict!, p.pieces),
      const Gap(2),
      Bubble(p.verdict!.question),
      Poke(
        Art(47, 20, (d) => d.owl(22, 19, 7.4)),
        says: owlSays,
        label: 'The owl',
      ),
    ],
  );
}

class TrailPage extends StatefulWidget {
  const TrailPage(this.p, {super.key});
  final Plan p;
  @override
  State<TrailPage> createState() => _TrailPageState();
}

class _TrailPageState extends State<TrailPage> {
  bool _words = false;
  final _open = <int>{};
  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    String name(int? id) =>
        p.people.where((s) => s.playerId == id).firstOrNull?.nickname ??
        'A friend';
    return Page56(
      sky: Sky.starry,
      head: Bar('${p.chits.length} CHITS'),
      children: [
        for (final (i, c) in p.chits.indexed) ...[
          ChitRow(
            c,
            [
              c.byTota ? 'Tota' : name(c.authorId),
              'turn ${i + 1}',
              if (c.buildOnId != null)
                "on ${name(p.chits.where((x) => x.id == c.buildOnId).firstOrNull?.authorId)}'s",
            ].join(', '),
            onTap: () => c.words == null
                ? toast(sheetContext(context), 'Only the chit is kept.')
                : setState(() => _open.remove(c.id) || _open.add(c.id)),
          ),
          if ((_words || _open.contains(c.id)) && c.words != null)
            Builder(
              builder: (context) => Padding(
                padding: EdgeInsets.only(bottom: 2 * context.u),
                child: Tx('“${c.words}”', F.sm, w: 600),
              ),
            ),
        ],
        if (p.chits.isEmpty) const Mid('Nobody left a chit that night.', F.bd),
      ],
      foot: [
        Btn.bone(
          _words ? 'HIDE THE WORDS' : 'SHOW THE WORDS',
          () => setState(() => _words = !_words),
        ),
      ],
    );
  }
}

/// The last star is given by life.
class WorkedPage extends ConsumerStatefulWidget {
  const WorkedPage(this.p, {super.key});
  final Plan p;
  @override
  ConsumerState<WorkedPage> createState() => _WorkedPageState();
}

class _WorkedPageState extends ConsumerState<WorkedPage> {
  Future<void> _say(String a) async {
    await client.plan.worked(widget.p.id!, a);
    ref.invalidate(plansProvider);
    if (mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 34,
    back: (p) => p.light(28, 14, 5),
    head: const Bar('DID IT WORK?'),
    children: [
      const Gap(16),
      TopicPan(widget.p.title, ribbon: 'YOUR PLAN'),
      const Gap(4),
      R(
        'It worked',
        icon: FontAwesomeIcons.check,
        sub: 'The best answer there is',
        on: true,
        rightWidget: const SizedBox(),
        onTap: () => _say('worked'),
      ),
      R(
        'Partly',
        icon: FontAwesomeIcons.circleHalfStroke,
        sub: 'Some of it held',
        onTap: () => _say('partly'),
      ),
      R(
        'It failed',
        icon: FontAwesomeIcons.xmark,
        sub: 'The most useful answer',
        onTap: () => _say('failed'),
      ),
      Quiet('We never tried', () => _say('never')),
    ],
  );
}
