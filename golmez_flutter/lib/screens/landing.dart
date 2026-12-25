import 'dart:math';

import 'package:flutter/services.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import 'arrive.dart';
import 'new_table.dart';
import 'plans.dart';
import 'stage.dart';

/// The website in a wide browser: the game itself, a code box, and below it how
/// a sitting works, sample plans, colleges and privacy.
class LandingPage extends StatefulWidget {
  const LandingPage({super.key, this.code});
  final String? code;
  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  late final _code = TextEditingController(text: widget.code);
  final _how = GlobalKey(), _plans = GlobalKey(), _colleges = GlobalKey();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _sit(BuildContext context) {
    final code = _code.text;
    if (code.length < 4) return toast(context, 'A table code has four digits.');
    go(context, SeatPage(next: (_) => JoinPage(code: code)));
  }

  void _start(BuildContext context) =>
      go(context, SeatPage(next: (_) => const KindPage()));

  void _show(GlobalKey k) => Scrollable.ensureVisible(
    k.currentContext!,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOut,
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = min(box.maxWidth / 180, max(box.maxHeight / 101.25, 5.0));
      final sky = skyNow();
      final x0 = (box.maxWidth / u - 180) / 2;
      const h = 112.0;
      Widget at(double x, double y, Widget child) =>
          Positioned(left: (x0 + x) * u, top: y * u, child: child);
      Widget mid(double x, double y, Widget child) => at(
        x,
        y,
        FractionalTranslation(
          translation: const Offset(-0.5, -0.5),
          child: child,
        ),
      );
      return Mm(
        u: u,
        sky: sky,
        child: Builder(
          builder: (context) => ColoredBox(
            color: context.c.skyG,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: h * u,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Positioned.fill(child: SkyBox(sky, 48, u)),
                        at(
                          0,
                          0,
                          IgnorePointer(
                            child: Loop(
                              const Duration(seconds: 4),
                              (_, t) => Art(180, h, (p) {
                                p
                                  ..sunmark(
                                    7,
                                    15,
                                    10,
                                    sun: p.day ? p.c.n800 : h400,
                                    people: p.day ? p.c.n800 : h200,
                                    table: p.day ? p.c.n800 : c050,
                                  )
                                  ..light(132, 16, 8)
                                  ..sit(
                                    132,
                                    78,
                                    36,
                                    const [
                                      3,
                                      5,
                                      2,
                                      7,
                                      4,
                                    ],
                                    7,
                                    bob: t,
                                  )
                                  ..slip(122, 77, 8, c050, 10)
                                  ..slip(143, 79, 8, h100, -12)
                                  ..chai(132, 79, 2.8, 4)
                                  ..monkey(100, 107, 8)
                                  ..cat(166, 107, 8);
                              }),
                            ),
                          ),
                        ),
                        at(19, 6, const Tx.al('Golmez', 11)),
                        at(
                          98,
                          3.4,
                          Row(
                            spacing: 4 * u,
                            children: [
                              Quiet('How it works', () => _show(_how)),
                              Quiet('Plans', () => _show(_plans)),
                              Quiet('Colleges', () => _show(_colleges)),
                            ],
                          ),
                        ),
                        at(
                          156,
                          3.6,
                          SizedBox2(
                            20,
                            Btn('Start', () => _start(context), h: 6.4),
                          ),
                        ),
                        mid(
                          44,
                          32,
                          const Shout('Big problem?', 20, color: c050),
                        ),
                        mid(45, 43, const Shout('Pull up a chair.', 20)),
                        at(
                          12,
                          54,
                          const SizedBox2(
                            68,
                            Tx(
                              "Friends talk, rate each other's ideas and build "
                              'one plan together. Then an owl judges it.',
                              8,
                              w: 600,
                            ),
                          ),
                        ),
                        at(
                          12,
                          72,
                          SizedBox2(
                            71,
                            Row(
                              spacing: 3 * u,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _codeBox(context)),
                                SizedBox2(
                                  26,
                                  Btn('SIT', () => _sit(context), h: 10),
                                ),
                              ],
                            ),
                          ),
                        ),
                        at(
                          12,
                          92,
                          Tx(
                            'Or open ${_site()}/#/screen on a television',
                            F.bd,
                            w: 700,
                            color: context.glow,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _part(
                    u,
                    _how,
                    'How it works',
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5 * u,
                      children: [
                        for (final (icon, name, what) in _steps)
                          Expanded(
                            child: Pan(
                              pad: const EdgeInsets.all(4),
                              child: SizedBox(
                                height: 34 * u,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 2 * u,
                                  children: [
                                    Pic(icon, 11),
                                    Tx.al(name, 9),
                                    Tx(what, 6.6, w: 600),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  _part(
                    u,
                    _plans,
                    'Plans a table could make',
                    Row(
                      spacing: 5 * u,
                      children: [
                        for (final (title, topic, shape, pieces, stars)
                            in samples)
                          Expanded(
                            child: Pan(
                              pad: const EdgeInsets.all(3),
                              child: SizedBox(
                                height: 84 * u,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Mid(topic, F.sm, w: 700),
                                    const Gap(2),
                                    Expanded(
                                      child: PlanSheet(
                                        title: title,
                                        shape: shape,
                                        pieces: pieces,
                                        stars: stars,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  _part(
                    u,
                    _colleges,
                    'Colleges',
                    const Tx(
                      'Any classroom works: each table of two to eight opens its own '
                      'code, any projector becomes its big screen, and a Quick '
                      'sitting takes five minutes. Joining is always free, in '
                      'any browser, and nobody learns who rated whom.',
                      9,
                      w: 600,
                    ),
                  ),
                  _part(
                    u,
                    null,
                    'What we keep',
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (icon, t) in _keep) Line(icon, t),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 14 * u),
                    child: SizedBox2(
                      50,
                      Btn('PULL UP A CHAIR', () => _start(context), h: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  Widget _codeBox(BuildContext context) => Pan(
    pad: const EdgeInsets.symmetric(horizontal: 4),
    child: SizedBox(
      height: 10.3 * context.u,
      child: Center(
        child: Material(
          type: MaterialType.transparency,
          child: TextField(
            controller: _code,
            maxLength: 4,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onSubmitted: (_) => _sit(context),
            cursorColor: context.c.j600,
            style: Tx.style(context, 9, 800, context.c.n800),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              counterText: '',
              hintText: 'Table code',
              hintStyle: Tx.style(
                context,
                9,
                800,
                Color.lerp(c200, context.c.j600, 0.82),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _part(double u, Key? key, String title, Widget child) => SizedBox(
    key: key,
    width: 156 * u,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 9 * u),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5 * u,
        children: [
          Semantics(header: true, child: Shout(title, 15, color: c050)),
          child,
        ],
      ),
    ),
  );
}

/// The address this page was opened from.
String _site() => Uri.base.host.isEmpty ? site : Uri.base.authority;

const _steps = [
  (
    FontAwesomeIcons.comments,
    'Talk',
    'Pick a problem, silly or serious. Everyone gets a turn, spoken or typed.',
  ),
  (
    FontAwesomeIcons.mugHot,
    'Pour',
    'Rate each idea with a glass of chai, cold to boiling. Nobody sees who '
        'poured what.',
  ),
  (
    FontAwesomeIcons.diagramProject,
    'Make',
    'Keep the best ideas and build one plan together: a flowchart, a poster, '
        'an invention.',
  ),
  (
    FontAwesomeIcons.gavel,
    'The owl',
    'Vakil Ullu reads the plan without knowing whose it is, and gives six '
        'marks and one hard question.',
  ),
];

const _keep = [
  (
    FontAwesomeIcons.microphoneSlash,
    'Your voice becomes words and is never stored.',
  ),
  (
    FontAwesomeIcons.eyeSlash,
    'Who rated what is forgotten the moment the glasses are counted.',
  ),
  (FontAwesomeIcons.gavel, 'The owl reads the plan. It never reads your name.'),
  (
    FontAwesomeIcons.trash,
    'Plans stay on your shelf, and you can leave at any time.',
  ),
];

List<PlanPiece> _list(List<String> steps) => [
  for (final (i, t) in steps.indexed)
    PlanPiece(
      id: i + 1,
      kind: PieceKind.step,
      text: t,
      y: i * 100 / steps.length,
    ),
];

/// Three plans from the design book.
final samples = <(String, String, PlanShape, List<PlanPiece>, int)>[
  (
    'The Monkey Treaty',
    'How do we get our cat back from a monkey who adopted it?',
    PlanShape.flowchart,
    [
      for (final (i, (k, t, x, y)) in const [
        (PieceKind.start, 'The monkey has our cat', 50.0, 2.0),
        (PieceKind.question, 'Is the cat happy?', 50.0, 26.0),
        (PieceKind.step, 'Visit every evening', 5.0, 56.0),
        (PieceKind.step, 'Bananas for one hour', 95.0, 56.0),
        (PieceKind.end, 'Shared cat', 50.0, 92.0),
      ].indexed)
        PlanPiece(id: i + 1, kind: k, text: t, x: x, y: y),
      for (final (i, (a, b, l)) in const [
        (1, 2, null),
        (2, 3, 'yes'),
        (2, 4, 'no'),
        (3, 5, null),
        (4, 5, null),
      ].indexed)
        PlanPiece(
          id: 10 + i,
          kind: PieceKind.arrow,
          fromId: a,
          toId: b,
          label: l,
        ),
    ],
    2,
  ),
  (
    'Phone free dinner',
    'Phones at dinner, so that we talk for twenty minutes',
    PlanShape.steps,
    _list(const [
      'One basket by the kitchen door',
      'The cook puts a phone in first',
      'Parents go before children',
      'Twenty minutes, then anyone may leave',
      'Whoever breaks it washes up',
    ]),
    3,
  ),
  (
    'Water you can see',
    'How do we stop wasting water in the hostel?',
    PlanShape.poster,
    _list(const [
      'A meter on every floor',
      'A race between floors',
      'The winning floor picks Sunday dinner',
    ]),
    3,
  ),
];
