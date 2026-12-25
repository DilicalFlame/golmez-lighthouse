import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'account.dart';
import 'circle.dart';
import 'hall.dart';
import 'home.dart';
import 'open.dart';
import 'scan.dart';
import 'new_table.dart';

Future<T?> go<T>(BuildContext context, Widget page) => Navigator.of(
  context,
).push<T>(MaterialPageRoute(builder: (_) => Scaffold(body: page)));

/// Home keeps the time of day outside the window.
Sky skyNow() => switch (DateTime.now().hour) {
  >= 5 && < 9 => Sky.dawn,
  >= 9 && < 17 => Sky.sunny,
  >= 17 && < 20 => Sky.sunset,
  _ => Sky.starry,
};

/// The logo while the app wakes up.
class Splash extends StatelessWidget {
  const Splash({super.key});
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 96,
    back: (p) => p.sunmark(5, 70, 46, sun: h400, people: h400, table: p.c.n800),
    scroll: false,
    children: const [
      Spacer(flex: 3),
      Shout('GOLMEZ', 23, color: c050),
      Gap(2),
      Mid('Sit down. Solve it.', F.md),
      Spacer(),
    ],
  );
}

class Welcome extends ConsumerWidget {
  const Welcome({super.key, this.code});

  /// A table code from a link; the person goes there after picking a seat.
  final String? code;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Page56(
    sky: Sky.dawn,
    floor: 44,
    scroll: false,
    world: Terrace(
      cy: 60,
      seats: const [
        Sitter(5, 'A guest', says: ['We need one more person.']),
        Sitter(3, 'A guest', says: ['The monkey took our cat.']),
        null,
        Sitter(4, 'A guest', says: ['Two bananas for the cat?']),
        Sitter(7, 'A guest', says: ['Drag to look around.']),
      ],
      onEmpty: () => _then(context, ref, (_) => JoinPage(code: code)),
    ),
    children: const [
      Gap(10),
      Center(child: Shout('Big problem?', 12.5, color: c050)),
      Center(child: Shout('Pull up a chair.', 12.5)),
    ],
    foot: [
      Btn(
        code == null ? 'JOIN A TABLE' : 'SIT AT TABLE $code',
        () => _then(context, ref, (_) => JoinPage(code: code)),
      ),
      Btn.bone(
        'Start a table',
        () => _then(context, ref, (_) => const KindPage()),
      ),
      Quiet('I have plans here', () => go(context, const SignInPage())),
    ],
  );

  void _then(BuildContext context, WidgetRef ref, WidgetBuilder next) =>
      go(context, SeatPage(next: next));
}

/// Name, face and age. Nothing else is asked.
class SeatPage extends ConsumerStatefulWidget {
  const SeatPage({super.key, this.next});
  final WidgetBuilder? next;
  @override
  ConsumerState<SeatPage> createState() => _SeatPageState();
}

class _SeatPageState extends ConsumerState<SeatPage> {
  late final _name = TextEditingController(
    text: ref.read(playerProvider).value?.nickname ?? '',
  );
  late int _person =
      ref.read(playerProvider).value?.person ?? 1 + Random().nextInt(8);
  late bool _adult = ref.read(playerProvider).value != null;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _sit() async {
    await ref.read(playerProvider.notifier).sitDown(_name.text, _person);
    if (!mounted) return;
    final nav = Navigator.of(context);
    if (widget.next case final next?) {
      nav.pushReplacement(
        MaterialPageRoute(builder: (context) => Scaffold(body: next(context))),
      );
    } else {
      nav.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    back: (p) => p.light(28, 14, 4),
    head: const Bar('WHO ARE YOU?'),
    children: [
      Center(
        child: PopIn(
          key: ValueKey(_person),
          child: Poke(
            Art(
              30,
              32,
              (p) => p.guy(_person, 15, 31, 9.4, pose: Pose.cheer),
            ),
            label: 'Person $_person',
          ),
        ),
      ),
      ListenableBuilder(
        listenable: _name,
        builder: (_, _) => Center(
          child: Plate(
            _name.text.trim().isEmpty ? 'YOU' : _name.text.trim().toUpperCase(),
          ),
        ),
      ),
      const Gap(3),
      Wrap(
        alignment: WrapAlignment.center,
        spacing: 1.5 * unitOf(context),
        runSpacing: 1.5 * unitOf(context),
        children: [
          for (var i = 1; i <= 8; i++)
            Builder(
              builder: (context) => Tap(
                onTap: () => setState(() => _person = i),
                label: 'Person $i',
                selected: _person == i,
                builder: (context, _) =>
                    Face(i, 4.2, ring: _person == i ? h400 : null),
              ),
            ),
        ],
      ),
      const Gap(3),
      Field(_name, hint: 'Nickname', max: 14, caps: TextCapitalization.words),
      const Gap(2),
      Builder(
        builder: (context) => Tap(
          onTap: () => setState(() => _adult = !_adult),
          selected: _adult,
          label: 'I am 18 or older and accept the terms',
          builder: (context, _) => Padding(
            padding: EdgeInsets.symmetric(vertical: 1.6 * context.u),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 1.6 * context.u,
              children: [
                Ic(
                  _adult
                      ? FontAwesomeIcons.solidSquareCheck
                      : FontAwesomeIcons.square,
                  F.hd,
                  color: context.c.s400,
                ),
                const Flexible(
                  child: Tx(
                    'I am 18 or older and accept the terms',
                    F.cap,
                    w: 700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
    foot: [
      ListenableBuilder(
        listenable: _name,
        builder: (_, _) => Btn(
          'SIT DOWN',
          _adult && _name.text.trim().isNotEmpty ? _sit : null,
        ),
      ),
    ],
  );
}

/// Four digits and you are in.
class JoinPage extends ConsumerStatefulWidget {
  const JoinPage({super.key, this.code});
  final String? code;
  @override
  ConsumerState<JoinPage> createState() => _JoinPageState();
}

class _JoinPageState extends ConsumerState<JoinPage> {
  String _code = '';
  bool _full = false, _busy = false;

  @override
  void initState() {
    super.initState();
    if (widget.code case final c?) {
      _code = c;
      WidgetsBinding.instance.addPostFrameCallback((_) => _try());
    }
  }

  Future<void> _press(String k) async {
    if (_busy) return;
    if (k == '#') {
      final code = await go<String>(context, const ScanPage());
      if (code == null || !mounted) return;
      setState(() => _code = code);
      return _try();
    }
    if (k == '<') {
      if (_code.isNotEmpty) {
        setState(() => _code = _code.substring(0, _code.length - 1));
      }
      return;
    }
    if (_code.length == 4) return;
    setState(() => _code += k);
    if (_code.length == 4) await _try();
  }

  Future<void> _try() async {
    _busy = true;
    try {
      final peek = await client.sitting.peek(_code);
      if (peek.full) {
        setState(() => _full = true);
        return;
      }
      if (peek.hallId case final hall?) {
        await client.hall.join(hall);
        if (mounted) hallAt(context, hall);
        return;
      }
      await client.sitting.join(_code);
      if (mounted) sitAt(context, peek.sittingId);
    } catch (e) {
      if (!mounted) return;
      toast(_inner ?? context, wordsFor(e));
      setState(() => _code = '');
    } finally {
      _busy = false;
    }
  }

  BuildContext? _inner; // below Page56, where the measure is known

  @override
  Widget build(BuildContext context) => _full
      ? Page56(
          sky: Sky.gloomy,
          floor: 32,
          head: Bar(
            '',
            onLeft: () => setState(() {
              _full = false;
              _code = '';
            }),
          ),
          children: [
            Round(
              58,
              r: 13,
              ring: 18.5,
              face: 3.7,
              seats: [for (var i = 1; i <= 8; i++) Sitter(i, '')],
            ),
            const Mid('All eight chairs are taken', F.ti, slab: true),
            const Gap(1.5),
            const Mid(
              'Open table 2 with the same topic and compare plans.',
              F.sm,
              w: 700,
            ),
          ],
          foot: [
            Btn('OPEN TABLE 2', () => go(context, const KindPage())),
            Btn.bone(
              'Bring everyone to one hall',
              () => go(context, const EventsPage()),
            ),
            Quiet(
              'Another code',
              () => setState(() {
                _full = false;
                _code = '';
              }),
            ),
          ],
        )
      : CallbackShortcuts(
          bindings: {
            for (var d = 0; d < 10; d++) ...{
              SingleActivator(_digits[d]): () => _press('$d'),
              SingleActivator(_pad[d]): () => _press('$d'),
            },
            const SingleActivator(LogicalKeyboardKey.backspace): () =>
                _press('<'),
          },
          child: Focus(
            autofocus: true,
            child: Page56(
              sky: Sky.dawn,
              head: const Bar('TABLE CODE'),
              children: [
                Builder(
                  builder: (context) {
                    _inner = context;
                    return const Gap(2);
                  },
                ),
                CodePlates(_code),
                const Gap(3),
                NearTables(ref.watch(nearProvider).value?.tables ?? const []),
                for (final row in const ['123', '456', '789', '#0<'])
                  Builder(
                    builder: (context) => Row(
                      spacing: 2 * context.u,
                      children: [
                        for (final k in row.split(''))
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                bottom: 1.5 * context.u,
                              ),
                              child: '<#'.contains(k)
                                  ? Btn.bone(
                                      '',
                                      () => _press(k),
                                      h: 10,
                                      size: F.hd,
                                      icon: k == '#'
                                          ? FontAwesomeIcons.qrcode
                                          : FontAwesomeIcons.deleteLeft,
                                      label: k == '#'
                                          ? 'Scan the code'
                                          : 'Delete a digit',
                                    )
                                  : Btn.bone(
                                      k,
                                      () => _press(k),
                                      h: 10,
                                      size: F.hd,
                                    ),
                            ),
                          ),
                      ],
                    ),
                  ),
                Builder(
                  builder: (context) => Quiet(
                    'Find an open table',
                    () => go(context, const OpenTablesPage()),
                  ),
                ),
              ],
            ),
          ),
        );

  static const _digits = [
    LogicalKeyboardKey.digit0,
    LogicalKeyboardKey.digit1,
    LogicalKeyboardKey.digit2,
    LogicalKeyboardKey.digit3,
    LogicalKeyboardKey.digit4,
    LogicalKeyboardKey.digit5,
    LogicalKeyboardKey.digit6,
    LogicalKeyboardKey.digit7,
    LogicalKeyboardKey.digit8,
    LogicalKeyboardKey.digit9,
  ];
  static const _pad = [
    LogicalKeyboardKey.numpad0,
    LogicalKeyboardKey.numpad1,
    LogicalKeyboardKey.numpad2,
    LogicalKeyboardKey.numpad3,
    LogicalKeyboardKey.numpad4,
    LogicalKeyboardKey.numpad5,
    LogicalKeyboardKey.numpad6,
    LogicalKeyboardKey.numpad7,
    LogicalKeyboardKey.numpad8,
    LogicalKeyboardKey.numpad9,
  ];
}

/// Tables on the same Wi-Fi, small and from above. One tap sits down.
class NearTables extends StatelessWidget {
  const NearTables(this.all, {super.key});
  final List<SittingPeek> all;
  @override
  Widget build(BuildContext context) => all.isEmpty
      ? const Column(
          children: [
            Mid("Look at the host's phone or the big screen", F.sm, w: 700),
            Gap(1),
            Mid('Tables on your Wi-Fi show up here', F.cap),
            Gap(3),
          ],
        )
      : Column(
          children: [
            const Mid('Or sit down here', F.sm, slab: true),
            const Gap(1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final t in all.take(3))
                  Expanded(
                    child: Tap(
                      label:
                          'Table of ${hostOf(t)}, ${t.people.length} people. '
                          'Sit down',
                      onTap: () async {
                        await client.sitting.join(t.code);
                        if (context.mounted) sitAt(context, t.sittingId);
                      },
                      builder: (context, down) => Column(
                        children: [
                          Art(15, 14, (p) {
                            p.table(7.5, 7, down ? 3.6 : 4);
                            for (final (i, s) in t.people.indexed) {
                              final o = Pen.chair(7.5, 7, 5.2, i, 8);
                              p.face(s.person, o.dx, o.dy, 1.6);
                            }
                          }),
                          NearTag(hostOf(t), gold: true),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const Gap(2.5),
          ],
        );
}

/// The table code on four pieces of paper.
class CodePlates extends StatelessWidget {
  const CodePlates(this.code, {super.key, this.size = 17, this.onTap});
  final VoidCallback? onTap;
  final String code;
  final double size;
  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Table code ${code.split('').join(' ')}',
    excludeSemantics: true,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 0.8 * context.u,
      children: [
        for (var i = 0; i < 4; i++)
          Pan(
            onTap: onTap,
            child: SizedBox(
              width: 9.6 * context.u,
              height: 12 * context.u,
              child: Center(
                child: Tx.al(
                  i < code.length ? code[i] : '',
                  size,
                  color: context.c.j800,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
