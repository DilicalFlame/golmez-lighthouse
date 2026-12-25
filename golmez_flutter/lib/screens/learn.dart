import '../kit/kit.dart';

/// The whole game in three gestures: pour, drop a chit, build the plan.
class LearnPage extends StatefulWidget {
  const LearnPage({super.key});
  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  int _at = 0;
  int? _poured;
  bool _in = false;
  final _chit = TextEditingController(text: 'Share the cat on weekends');

  @override
  void dispose() {
    _chit.dispose();
    super.dispose();
  }

  void _next() => setState(() => _at++);

  Widget get _dots => Semantics(
    label: 'Step ${_at + 1} of 3',
    child: Center(
      child: Art(12, 3, (p) {
        for (var i = 0; i < 3; i++) {
          p.circle(2 + i * 4, 1.5, 1.1, i == _at ? h400 : p.c.s200);
        }
      }),
    ),
  );

  Widget _head(String title) => Bar(
    title,
    left: const SizedBox(),
    right: Builder(
      builder: (context) => RoundBtn(
        FontAwesomeIcons.xmark,
        'Close',
        () => Navigator.of(context).pop(),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => switch (_at) {
    0 => Page56(
      sky: Sky.sunny,
      floor: 30,
      head: _head(''),
      children: [
        const Bubble('Give the monkey his own cat. Problem solved.'),
        const Gap(2),
        Center(
          child: Loop(
            const Duration(milliseconds: 600),
            (_, t) => Art(28, 26, (p) => p.guy(6, 14, 25, 7, talk: t < 0.5)),
          ),
        ),
        const Gap(2),
        const Mid('How warm is that idea?', F.bd, slab: true),
        const Gap(2),
        Five(_poured, (n) => setState(() => _poured = n)),
        const Gap(1.5),
        const Mid('At a table, nobody sees what you poured.', F.cap, w: 700),
        const Gap(2),
        _dots,
      ],
      foot: [Btn('POUR', _poured == null ? null : _next)],
    ),
    1 => Page56(
      sky: Sky.sunny,
      floor: 32,
      head: _head(''),
      children: [
        Scene(
          60,
          draw: (p) {
            p
              ..table(28, 30, 14)
              ..slip(24, 29, 7, c050, 10);
            for (final (i, id) in const [3, 5, 7].indexed) {
              final o = Pen.chair(28, 30, 20, i, 3);
              p.face(id, o.dx, o.dy, 4.2);
            }
          },
        ),
        const Mid('Now your own idea, in one line', F.bd, slab: true),
        const Gap(2),
        Field(_chit, max: 80),
        const Gap(2),
        _dots,
      ],
      foot: [
        ListenableBuilder(
          listenable: _chit,
          builder: (_, _) =>
              Btn('DROP IT', _chit.text.trim().isEmpty ? null : _next),
        ),
      ],
    ),
    _ => Page56(
      sky: Sky.sunset,
      scroll: false,
      head: _head(_in ? 'THAT IS A PLAN' : 'DRAG IT IN'),
      children: [
        Expanded(child: _build()),
        const Gap(2),
        _dots,
      ],
      foot: [
        Btn(
          'I AM READY',
          _in ? () => Navigator.of(context).pop() : null,
        ),
      ],
    ),
  };

  Widget _build() => Builder(
    builder: (context) {
      final u = context.u;
      final chit = Chit(
        _chit.text.trim(),
        w: 32,
        h: 9,
        color: h200,
        turn: _in ? 0 : -5,
        size: F.sm,
      );
      Widget box(String t, Color color) => Pan(
        color: color,
        pad: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
        child: Mid(t, F.sm),
      );
      return Column(
        children: [
          Expanded(
            child: Pan(
              pad: const EdgeInsets.all(3),
              child: SizedBox(
                width: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      box('Monkey has the cat', h400),
                      const Icon2(FontAwesomeIcons.arrowDown),
                      const Gap(1),
                      box('Is the cat happy?', brand.j100),
                      const Icon2(FontAwesomeIcons.arrowDown),
                      const Gap(1),
                      DragTarget<int>(
                        onAcceptWithDetails: (_) => setState(() => _in = true),
                        builder: (context, over, _) => _in
                            ? PopIn(child: chit)
                            : Container(
                                width: 34 * u,
                                height: 12 * u,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: over.isEmpty ? null : h100,
                                  borderRadius: BorderRadius.circular(u),
                                  border: Border.all(
                                    color: context.c.j400,
                                    width: 0.4 * u,
                                  ),
                                ),
                                child: const Mid('Here', F.sm),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Gap(3),
          SizedBox(
            height: 14 * u,
            child: _in
                ? const Mid(
                    'Pour, drop, build. That is the whole game.',
                    F.md,
                    slab: true,
                  )
                : Draggable<int>(
                    data: 1,
                    feedback: Mm(u: u, sky: Sky.sunset, child: chit),
                    childWhenDragging: const SizedBox(),
                    // A tap does it too, for a keyboard or a screen reader.
                    child: Tap(
                      onTap: () => setState(() => _in = true),
                      label: 'Put “${_chit.text}” into the plan',
                      builder: (_, _) => chit,
                    ),
                  ),
          ),
        ],
      );
    },
  );
}
