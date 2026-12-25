import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'hall.dart' show dayAndTime;
import 'problems.dart' show problemsProvider;
import 'shop.dart';
import 'topics.dart';

final keeperProvider = FutureProvider<bool>((ref) => client.keeper.am());
final tonightProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.tonight(),
);
final keeperTopicsProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.topics(),
);
final labProvider = FutureProvider.autoDispose((ref) => client.keeper.lab());
final reportsProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.reports(),
);
final costsProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.costs(),
);
final switchesProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.switches(),
);
final giftsProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.gifts(),
);

final waitingPlansProvider = FutureProvider.autoDispose(
  (ref) => client.keeper.plansWaiting(),
);

const _places = [
  (FontAwesomeIcons.house, 'Tonight'),
  (FontAwesomeIcons.scroll, 'Topics'),
  (FontAwesomeIcons.gavel, 'Judge lab'),
  (FontAwesomeIcons.flag, 'Reports'),
  (FontAwesomeIcons.handshake, 'Problems'),
  (FontAwesomeIcons.coins, 'Costs'),
  (FontAwesomeIcons.gift, 'Gifts'),
  (FontAwesomeIcons.toggleOn, 'Switches'),
];

/// For the team. The server decides who may see any of it.
class KeepersPage extends ConsumerStatefulWidget {
  const KeepersPage({super.key, this.at = 0});
  final int at;
  @override
  ConsumerState<KeepersPage> createState() => _KeepersPageState();
}

class _KeepersPageState extends ConsumerState<KeepersPage> {
  late int _at = widget.at;
  @override
  Widget build(BuildContext context) {
    final player = ref.watch(playerProvider);
    if (!player.hasValue) return const Splash();
    if (player.value == null) return const Welcome();
    final am = ref.watch(keeperProvider);
    if (!(am.value ?? false)) return const _Door();
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 900;
    final u = wide ? max(size.width / 180, 6.5) : unitOf(context);
    final page = switch (_at) {
      0 => _Tonight((i) => setState(() => _at = i)),
      1 => const _Topics(),
      2 => const _Lab(),
      3 => const _Reports(),
      4 => const _Problems(),
      5 => const _Costs(),
      6 => const _Gifts(),
      _ => const _Switches(),
    };
    final body = Mm(
      u: u,
      sky: Sky.night,
      onPaper: true,
      child: Builder(
        builder: (context) => ColoredBox(
          color: Color.lerp(c100, const Color(0xFFFFFFFF), 0.45)!,
          child: Roll(
            key: ValueKey(_at),
            pad: EdgeInsets.all(5 * u),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Tx.al(_places[_at].$2, 13),
                const Gap(3),
                page,
              ],
            ),
          ),
        ),
      ),
    );
    final rail = Mm(
      u: u,
      sky: Sky.night,
      child: Builder(
        builder: (context) => ColoredBox(
          color: context.c.n800,
          child: SafeArea(
            child: wide
                ? Padding(
                    padding: EdgeInsets.all(2.6 * u),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Gap(2),
                        const Tx.al('Golmez', 8.6),
                        Tx('Keepers', F.cap, color: context.c.j200),
                        const Gap(4),
                        for (var i = 0; i < _places.length; i++) _tab(i),
                        const Spacer(),
                        if (Navigator.of(context).canPop())
                          Quiet(
                            'Back to the terrace',
                            () => Navigator.of(context).pop(),
                          ),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(1.6 * u),
                    child: Row(
                      children: [
                        if (Navigator.of(context).canPop())
                          RoundBtn(
                            FontAwesomeIcons.arrowLeft,
                            'Back',
                            () => Navigator.of(context).pop(),
                          ),
                        const Gap(1),
                        for (var i = 0; i < _places.length; i++) _tab(i),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
    return wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(width: 35 * u, child: rail),
              Expanded(child: body),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              rail,
              Expanded(child: body),
            ],
          );
  }

  Widget _tab(int i) => Tap(
    label: _places[i].$2,
    selected: i == _at,
    onTap: () => setState(() => _at = i),
    builder: (context, _) => Container(
      padding: EdgeInsets.symmetric(
        horizontal: 2.4 * context.u,
        vertical: 1.8 * context.u,
      ),
      decoration: BoxDecoration(
        color: i == _at ? h400 : null,
        borderRadius: BorderRadius.circular(1.6 * context.u),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 2 * context.u,
        children: [
          Ic(
            _places[i].$1,
            F.sm,
            color: i == _at ? context.c.n800 : context.c.j200,
          ),
          Tx(
            _places[i].$2,
            F.bd,
            color: i == _at ? context.c.n800 : context.c.j100,
          ),
        ],
      ),
    ),
  );
}

/// The team's code opens the console once; the server remembers who came in.
class _Door extends ConsumerStatefulWidget {
  const _Door();
  @override
  ConsumerState<_Door> createState() => _DoorState();
}

class _DoorState extends ConsumerState<_Door> {
  final _code = TextEditingController();
  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.night,
    head: const Bar('KEEPERS'),
    children: [
      const Gap(10),
      const Mid('For the people who run Golmez', F.md, slab: true),
      const Gap(4),
      Field(
        _code,
        max: 80,
        hint: "The keepers' code",
        caps: TextCapitalization.none,
      ),
    ],
    foot: [
      Btn('OPEN', () async {
        await client.keeper.enter(_code.text);
        ref.invalidate(keeperProvider);
      }),
    ],
  );
}

/// What came back, or a way to ask again.
Widget _when<T>(
  WidgetRef ref,
  FutureProvider<T> p,
  Widget Function(T) then,
) {
  final v = ref.watch(p);
  return v.hasValue
      ? then(v.requireValue)
      : v.hasError
      ? R(
          wordsFor(v.error!),
          icon: FontAwesomeIcons.arrowsRotate,
          sub: 'Tap to try again',
          onTap: () => ref.invalidate(p),
        )
      : const Mid('One moment', F.bd);
}

/// Cards side by side, as many as fit.
class _Cards extends StatelessWidget {
  const _Cards(this.children, {this.w = 44});
  final List<Widget> children;
  final double w;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final u = context.u, gap = 2.0 * u;
      final n = max(1, min(children.length, box.maxWidth ~/ (w * u)));
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final c in children)
            SizedBox(
              width: ((box.maxWidth - gap * (n - 1)) / n).floorToDouble(),
              child: c,
            ),
        ],
      );
    },
  );
}

class _Num extends StatelessWidget {
  const _Num(this.name, this.n, this.sub, {this.onTap});
  final VoidCallback? onTap;
  final String name, n, sub;
  @override
  Widget build(BuildContext context) => Pan(
    onTap: onTap,
    label: onTap == null ? null : '$name: $n, $sub',
    pad: const EdgeInsets.all(2.6),
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Tx(name, F.cap, color: context.slate),
          Tx.al(n, 13),
          Tx(sub, F.cap, w: 700, color: context.slate),
        ],
      ),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card(this.title, this.children);
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Pan(
    pad: const EdgeInsets.all(3),
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 1.4 * context.u,
        children: [Tx.al(title, F.bd), ...children],
      ),
    ),
  );
}

String _paise(int n) =>
    n < 10000 ? '₹${(n / 100).toStringAsFixed(2)}' : rupees((n / 100).round());

String _ago(DateTime t) {
  final d = DateTime.now().difference(t);
  return d.inMinutes < 60
      ? '${max(0, d.inMinutes)} min ago'
      : d.inHours < 48
      ? '${d.inHours} h ago'
      : '${d.inDays} days ago';
}

class _Tonight extends ConsumerWidget {
  const _Tonight(this.open);
  final void Function(int place) open;
  @override
  Widget build(BuildContext context, WidgetRef ref) => _when(
    ref,
    tonightProvider,
    (t) {
      final top = t.hours.fold(1, max);
      final now = DateTime.now()
          .toUtc()
          .add(const Duration(hours: 5, minutes: 30))
          .hour;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Cards(w: 24, [
            _Num('TABLES OPEN', '${t.tables}', '${t.people} people'),
            _Num('PLANS TODAY', '${t.plans}', 'usual: ${t.usual}'),
            _Num(
              "OWL'S TIME",
              t.owlMillis == null ? '–' : '${(t.owlMillis! / 1000).round()} s',
              'goal: under 20',
              onTap: () => open(2),
            ),
            _Num(
              'SPENT TODAY',
              _paise(t.spent),
              'limit: ${_paise(t.limit)}',
              onTap: () => open(5),
            ),
          ]),
          const Gap(3),
          _Cards([
            _Card('Sittings by hour', [
              Semantics(
                label:
                    'Sittings begun today by hour: '
                    '${[for (final (h, n) in t.hours.indexed)
                      if (n > 0) '$h o’clock $n'].join(', ')}',
                child: SizedBox(
                  height: 34 * context.u,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: 0.6 * context.u,
                    children: [
                      for (final (h, n) in t.hours.indexed)
                        Expanded(
                          child: Container(
                            height: (0.4 + 32 * n / top) * context.u,
                            color: h == now ? h400 : brand.j200,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Builder(
                builder: (context) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final s in ['12 am', 'noon', '11 pm'])
                      Tx(s, F.cap, w: 700, color: context.slate),
                  ],
                ),
              ),
            ]),
            _Card('Needs a person', [
              if (t.reports > 0)
                R(
                  '${t.reports} report${t.reports == 1 ? '' : 's'}',
                  icon: FontAwesomeIcons.flag,
                  sub: 'Oldest ${_ago(t.oldestReport!)}',
                  on: true,
                  onTap: () => open(3),
                ),
              if (t.topicsWaiting > 0)
                R(
                  '${t.topicsWaiting} topic${t.topicsWaiting == 1 ? '' : 's'} waiting',
                  icon: FontAwesomeIcons.scroll,
                  onTap: () => open(1),
                ),
              if (t.plansWaiting > 0)
                Builder(
                  builder: (context) => R(
                    '${t.plansWaiting} World plan${t.plansWaiting == 1 ? '' : 's'} to read',
                    icon: FontAwesomeIcons.earthAsia,
                    onTap: () => go(context, const WaitingPlansPage()),
                  ),
                ),
              if (t.reports + t.topicsWaiting + t.plansWaiting == 0)
                const Tx('Nothing. Have a chai.', F.bd),
            ]),
          ]),
        ],
      );
    },
  );
}

const _stateNames = {
  TopicState.live: 'Live',
  TopicState.waiting: 'Waiting',
  TopicState.reword: 'Reword',
};

class _Topics extends ConsumerStatefulWidget {
  const _Topics();
  @override
  ConsumerState<_Topics> createState() => _TopicsState();
}

class _TopicsState extends ConsumerState<_Topics> {
  final _text = TextEditingController();
  TopicSize _size = TopicSize.home;
  TopicSize? _only;
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save(TopicCard card, TopicState s) async {
    final r = await client.keeper.saveTopic(card, s);
    ref.invalidate(keeperTopicsProvider);
    if (mounted) {
      toast(
        context,
        r.state == s
            ? '${_stateNames[s]}.'
            : 'You have agreed. A second keeper must agree too.',
      );
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Card('New topic', [
        Field(
          _text,
          max: 140,
          lines: 2,
          hint: 'How do two towns share a bridge?',
        ),
        Seg(sizeNames, _size, (s) => setState(() => _size = s)),
        Btn('ADD IT', () async {
          await _save(
            TopicCard(text: _text.text, size: _size, affected: [], done: ''),
            TopicState.live,
          );
          _text.clear();
        }),
      ]),
      const Gap(3),
      Chips(
        sizeNames,
        (s) => s == _only,
        (s) => setState(() => _only = _only == s ? null : s),
      ),
      const Gap(2),
      _when(
        ref,
        keeperTopicsProvider,
        (all) => Column(
          children: [
            for (final t in all)
              if (_only == null || t.card.size == _only)
                R(
                  t.text,
                  icon: sizeArt[t.card.size]!.$1,
                  sub:
                      'Played ${t.plays}, skipped '
                      '${t.plays + t.skips == 0 ? 0 : 100 * t.skips ~/ (t.plays + t.skips)}%'
                      '${t.state == TopicState.waiting ? ', ${t.approvals.length} agreed' : ''}',
                  right: _stateNames[t.state],
                  on: t.state != TopicState.live,
                  onTap: () => sheet<void>(
                    context,
                    (context) => [
                      Mid(t.text, F.md, slab: true),
                      const Gap(3),
                      for (final s in TopicState.values)
                        if (s != t.state || s == TopicState.waiting)
                          Btn.bone(
                            switch (s) {
                              TopicState.live => 'Put it in the deck',
                              TopicState.waiting => 'Take it out for now',
                              TopicState.reword => 'Needs better words',
                            },
                            () async {
                              await _save(t.card, s);
                              if (context.mounted) shut(context);
                            },
                          ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    ],
  );
}

class _Lab extends ConsumerWidget {
  const _Lab();
  @override
  Widget build(BuildContext context, WidgetRef ref) => _when(ref, labProvider, (
    all,
  ) {
    final both = [
      for (final p in all)
        if (p.people != null) p,
    ];
    final gap = both.isEmpty
        ? null
        : both.fold(0, (n, p) => n + (p.owl - p.people!).abs()) / both.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Cards([
          _Num(
            'GAP FROM PEOPLE',
            gap == null ? '–' : gap.toStringAsFixed(1),
            'points, goal: under 8',
          ),
          _Num('MARKED BY PEOPLE', '${both.length}', 'of ${all.length}'),
          _Card("People's marks against the owl's", [
            Center(
              child: Art(40, 26, label: 'One dot for each marked plan', (p) {
                p.canvas
                  ..drawLine(
                    const Offset(2, 24),
                    const Offset(38, 24),
                    p.line(c200, 0.4),
                  )
                  ..drawLine(
                    const Offset(2, 24),
                    const Offset(38, 2),
                    p.line(brand.j400, 0.4, 0.6),
                  );
                for (final b in both) {
                  p.circle(
                    2 + 36 * b.people! / 100,
                    24 - 22 * b.owl / 100,
                    0.9,
                    h600,
                  );
                }
              }),
            ),
          ]),
        ]),
        const Gap(3),
        if (all.isEmpty)
          const Note(
            'Plans appear here when all their authors have made them '
            'public. Private plans are never shown to keepers.',
          ),
        for (final p in all)
          R(
            p.topic,
            icon: FontAwesomeIcons.scroll,
            sub: p.people == null
                ? 'Nobody has marked it'
                : 'People: ${p.people}',
            right: p.mine == null ? 'Mark it' : 'Owl: ${p.owl}',
            onTap: () => go(context, MarkPage(p)),
          ),
      ],
    );
  });
}

/// The owl's mark is shown only after one's own.
class MarkPage extends ConsumerStatefulWidget {
  const MarkPage(this.p, {super.key});
  final LabPlan p;
  @override
  ConsumerState<MarkPage> createState() => _MarkPageState();
}

class _MarkPageState extends ConsumerState<MarkPage> {
  late double _mark = (widget.p.mine ?? 50).toDouble();
  late bool _said = widget.p.mine != null;
  int? _again;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.night,
    head: const Bar('YOUR MARK'),
    children: [
      TopicPan(widget.p.topic),
      const Gap(2),
      Pan(
        pad: const EdgeInsets.all(3),
        child: Tx(widget.p.asText, F.sm, w: 700),
      ),
      const Gap(3),
      Mid('${_mark.round()}', 20, slab: true),
      Material(
        type: MaterialType.transparency,
        child: Slider(
          value: _mark,
          max: 100,
          divisions: 100,
          label: '${_mark.round()}',
          onChanged: (v) => setState(() => _mark = v),
        ),
      ),
      if (_said)
        Note(
          'The owl said ${widget.p.owl}.'
          '${_again == null ? '' : ' Reading it again: $_again, ${(_again! - widget.p.owl).abs()} apart.'}',
          icon: FontAwesomeIcons.gavel,
        ),
    ],
    foot: [
      Btn(_said ? 'CHANGE MY MARK' : 'THAT IS MY MARK', () async {
        await client.keeper.mark(widget.p.planId, _mark.round());
        ref.invalidate(labProvider);
        if (mounted) setState(() => _said = true);
      }),
      if (_said)
        Btn.bone('Ask the owl once more', () async {
          final n = await client.keeper.readAgain(widget.p.planId);
          if (mounted) setState(() => _again = n);
        }),
    ],
  );
}

class _Reports extends ConsumerWidget {
  const _Reports();
  @override
  Widget build(BuildContext context, WidgetRef ref) => _when(
    ref,
    reportsProvider,
    (all) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (all.isEmpty) const Tx('Nobody has reported anything.', F.bd),
        for (final r in all)
          R(
            r.reason,
            icon: FontAwesomeIcons.flag,
            sub:
                'Sitting ${r.sittingId}, ${_ago(r.at)}'
                '${r.closing ? '. A second keeper is needed' : ''}',
            on: r.harm > 2 || r.closing,
            rightWidget: const SizedBox(),
            onTap: () => go(context, OneReportPage(r)),
          ),
      ],
    ),
  );
}

class OneReportPage extends ConsumerStatefulWidget {
  const OneReportPage(this.r, {super.key});
  final ReportRow r;
  @override
  ConsumerState<OneReportPage> createState() => _OneReportPageState();
}

class _OneReportPageState extends ConsumerState<OneReportPage> {
  final _why = TextEditingController();
  String? _names;
  @override
  void dispose() {
    _why.dispose();
    super.dispose();
  }

  Future<void> _decide(BuildContext context, String action) async {
    final done = await client.keeper.decide(widget.r.id, action);
    ref
      ..invalidate(reportsProvider)
      ..invalidate(tonightProvider);
    if (!context.mounted) return;
    toast(context, done ? 'Done.' : 'Noted. A second keeper must agree.');
    shut(context);
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.r;
    return Page56(
      sky: Sky.night,
      head: const Bar('REPORT'),
      children: [
        Mid(r.reason, F.ti, slab: true),
        Mid(dayAndTime(r.at), F.sm, w: 700),
        const Gap(3),
        if (r.note != null && r.note!.isNotEmpty) Note(r.note!),
        const Sc('Last words at the table'),
        Pan(
          pad: const EdgeInsets.all(3),
          child: Tx(
            r.excerpt == null || r.excerpt!.isEmpty
                ? 'Nothing had been said.'
                : r.excerpt!,
            F.sm,
            w: 700,
          ),
        ),
        const Sc('Names'),
        if (_names != null)
          Note(_names!, icon: FontAwesomeIcons.user)
        else ...[
          Field(_why, max: 200, hint: 'Why do you need the names?'),
          Builder(
            builder: (context) =>
                Quiet('Show them. This is written down.', () async {
                  final n = await client.keeper.who(r.id, _why.text);
                  if (mounted) setState(() => _names = n);
                }),
          ),
        ],
      ],
      foot: [
        Builder(
          builder: (context) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 2 * context.u,
                children: [
                  Expanded(
                    child: Btn.bone(
                      'No action',
                      () => _decide(context, 'none'),
                    ),
                  ),
                  if (r.about)
                    Expanded(
                      child: Btn(
                        'Warn',
                        () => _decide(context, 'warn'),
                        h: 8.4,
                      ),
                    ),
                ],
              ),
              if (r.about)
                Row(
                  spacing: 2 * context.u,
                  children: [
                    Expanded(
                      child: Btn.bone(
                        'Rest 7 days',
                        () => _decide(context, 'rest'),
                      ),
                    ),
                    Expanded(
                      child: Btn(
                        r.closing ? 'Agree to close' : 'Close account',
                        () => _decide(context, 'close'),
                        kind: BtnKind.bad,
                        h: 8.4,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Costs extends ConsumerStatefulWidget {
  const _Costs();
  @override
  ConsumerState<_Costs> createState() => _CostsState();
}

class _CostsState extends ConsumerState<_Costs> {
  final _limit = TextEditingController();
  @override
  void dispose() {
    _limit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _when(ref, costsProvider, (c) {
    final all = c.speech + c.owl;
    final spent = ref.watch(tonightProvider).value?.spent ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Cards(w: 34, [
          _Num(
            'EACH PLAN',
            c.sittings == 0 ? '–' : _paise(all ~/ c.sittings),
            '${c.sittings} in 30 days',
          ),
          _Num('30 DAYS', _paise(all), 'estimated from use'),
          _Num('TODAY', _paise(spent), 'limit: ${_paise(c.limit)}'),
        ]),
        const Gap(3),
        _Cards([
          _Card('Where it goes', [
            for (final (name, n) in [
              ('Speech to text', c.speech),
              ('The owl', c.owl),
            ]) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Tx(name, F.bd), Tx.al(_paise(n), F.bd)],
              ),
              Meter(all == 0 ? 0 : n / all, h: 1.6),
            ],
          ]),
          _Card("Tonight's limit", [
            Meter(c.limit == 0 ? 1 : min(1, spent / c.limit), h: 3),
            const Tx(
              'When it is reached, captions stop for tables without a pass. '
              'Typing and judging go on.',
              F.sm,
              w: 700,
            ),
            Field(
              _limit,
              max: 6,
              hint: '${c.limit ~/ 100}',
              label: 'Limit in rupees',
              keyboard: TextInputType.number,
            ),
            Builder(
              builder: (context) => Btn.bone('Change the limit', () async {
                final n = int.tryParse(_limit.text.trim());
                if (n == null) {
                  return toast(context, 'Type a number of rupees.');
                }
                await client.keeper.setLimit(n);
                ref
                  ..invalidate(costsProvider)
                  ..invalidate(tonightProvider);
              }),
            ),
          ]),
        ]),
      ],
    );
  });
}

class _Gifts extends ConsumerStatefulWidget {
  const _Gifts();
  @override
  ConsumerState<_Gifts> createState() => _GiftsState();
}

class _GiftsState extends ConsumerState<_Gifts> {
  String _sku = 'place:stall';
  int _people = 1;
  @override
  Widget build(BuildContext context) {
    final names = {
      for (final i in ref.watch(shopProvider).value ?? const <ShopItem>[])
        i.sku: i.name,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Card('Make a code', [
          Chips(names, (s) => s == _sku, (s) => setState(() => _sku = s)),
          Seg(
            const {1: '1 person', 10: '10', 50: '50'},
            _people,
            (n) => setState(() => _people = n),
          ),
          Btn('MAKE IT', () async {
            await client.keeper.makeGift(_sku, _people);
            ref.invalidate(giftsProvider);
          }),
        ]),
        const Gap(3),
        _when(
          ref,
          giftsProvider,
          (all) => Column(
            children: [
              for (final g in all)
                R(
                  g.code,
                  icon: FontAwesomeIcons.gift,
                  sub: names[g.sku] ?? g.sku,
                  right: g.left == 0 ? 'Used' : '${g.left} left',
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Switches extends ConsumerWidget {
  const _Switches();
  static const _all = {
    'voice': (
      'Captions',
      'Speech becomes words. Off: everyone types',
      FontAwesomeIcons.microphone,
    ),
    'openTables': (
      'Open tables',
      'Only while a keeper is awake to read reports',
      FontAwesomeIcons.doorOpen,
    ),
    'prices': (
      'Prices',
      'More than eight people need an open house or a group day',
      FontAwesomeIcons.crown,
    ),
  };
  @override
  Widget build(BuildContext context, WidgetRef ref) => _when(
    ref,
    switchesProvider,
    (on) => Column(
      children: [
        for (final e in _all.entries)
          Toggle(
            e.value.$1,
            e.value.$2,
            e.value.$3,
            on[e.key] ?? false,
            () async {
              await client.keeper.setSwitch(e.key, !(on[e.key] ?? false));
              ref.invalidate(switchesProvider);
            },
          ),
      ],
    ),
  );
}

/// World plans their authors want to show: nobody else sees them before this.
class WaitingPlansPage extends ConsumerWidget {
  const WaitingPlansPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Page56(
    sky: Sky.night,
    head: const Bar('WORLD PLANS'),
    children: [
      const Note('Does it attack a people, a faith or a person? Then no.'),
      const Gap(2),
      _when(
        ref,
        waitingPlansProvider,
        (all) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (all.isEmpty) const Mid('Nothing to read.', F.bd),
            for (final p in all) ...[
              Mid(p.topic.text, F.bd, slab: true),
              const Gap(1),
              Pan(
                pad: const EdgeInsets.all(3),
                child: Tx(
                  [
                    p.title,
                    for (final x in p.pieces)
                      if ((x.text ?? '').isNotEmpty &&
                          x.kind != PieceKind.title)
                        '• ${x.text}',
                  ].join('\n'),
                  F.sm,
                  w: 700,
                ),
              ),
              const Gap(1),
              Row(
                children: [
                  for (final (yes, name) in [(false, 'No'), (true, 'Show it')])
                    Expanded(
                      child: Builder(
                        builder: (context) => Btn.bone(name, () async {
                          await client.keeper.clearPlan(p.id!, yes);
                          ref
                            ..invalidate(waitingPlansProvider)
                            ..invalidate(tonightProvider);
                        }),
                      ),
                    ),
                ],
              ),
              const Gap(3),
            ],
          ],
        ),
      ),
    ],
  );
}

final entriesProvider = FutureProvider.autoDispose.family<List<EntryView>, int>(
  (ref, id) => client.problem.entries(id),
);

class _Problems extends ConsumerStatefulWidget {
  const _Problems();
  @override
  ConsumerState<_Problems> createState() => _ProblemsState();
}

class _ProblemsState extends ConsumerState<_Problems> {
  final _title = TextEditingController(),
      _by = TextEditingController(),
      _prize = TextEditingController();
  int _days = 30;
  @override
  void dispose() {
    _title.dispose();
    _by.dispose();
    _prize.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _Card('Post a problem', [
        Field(
          _title,
          max: 140,
          lines: 2,
          hint: 'Cut canteen waiting to under five minutes',
          label: 'The problem',
        ),
        Field(_by, max: 60, hint: 'Who is asking', label: 'Who is asking'),
        Field(_prize, max: 60, hint: 'A certificate', label: 'The prize'),
        Seg(
          const {7: '7 days', 30: '30 days', 60: '60 days'},
          _days,
          (n) => setState(() => _days = n),
        ),
        const Tx(
          'No money before a lawyer has read the rules.',
          F.sm,
          w: 700,
        ),
        Btn('POST IT', () async {
          await client.problem.post(
            _title.text,
            _by.text,
            _prize.text,
            DateTime.now().add(Duration(days: _days)).toUtc(),
          );
          _title.clear();
          _by.clear();
          _prize.clear();
          ref.invalidate(problemsProvider);
        }),
      ]),
      const Gap(3),
      _when(
        ref,
        problemsProvider,
        (all) => Column(
          children: [
            for (final p in all)
              R(
                p.title,
                icon: FontAwesomeIcons.handshake,
                sub: '${p.by}, ${p.sent} plans sent',
                right: p.winner != null
                    ? 'Decided'
                    : p.closesAt.isAfter(DateTime.now())
                    ? 'Open'
                    : 'Decide',
                onTap: () => go(context, DecidePage(p)),
              ),
          ],
        ),
      ),
    ],
  );
}

/// The plans that were sent, without names. One vote each, with a reason.
class DecidePage extends ConsumerStatefulWidget {
  const DecidePage(this.p, {super.key});
  final ProblemView p;
  @override
  ConsumerState<DecidePage> createState() => _DecidePageState();
}

class _DecidePageState extends ConsumerState<DecidePage> {
  final _why = TextEditingController();
  int? _at;
  @override
  void dispose() {
    _why.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    final may = p.winner == null && !p.closesAt.isAfter(DateTime.now());
    return Page56(
      sky: Sky.night,
      head: const Bar('THE DECISION'),
      children: [
        Mid(p.title, F.md, slab: true),
        const Gap(3),
        _when(
          ref,
          entriesProvider(p.id),
          (all) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (all.isEmpty) const Mid('No plan has been sent.', F.bd),
              for (final e in all) ...[
                R(
                  e.plan.title,
                  icon: FontAwesomeIcons.scroll,
                  sub:
                      'Owl: ${e.plan.score ?? '–'}. ${e.votes} of 3 votes'
                      '${e.iVoted ? ', one is yours' : ''}',
                  on: _at == e.id,
                  onTap: () => setState(() => _at = _at == e.id ? null : e.id),
                ),
                if (_at == e.id)
                  Pan(
                    pad: const EdgeInsets.all(3),
                    child: Tx(
                      [
                        for (final x in e.plan.pieces)
                          if ((x.text ?? '').isNotEmpty) '• ${x.text}',
                      ].join('\n'),
                      F.sm,
                      w: 700,
                    ),
                  ),
              ],
            ],
          ),
        ),
        if (may && _at != null) ...[
          const Sc('Why this one? Everyone will read it'),
          Field(_why, max: 200, lines: 2, hint: 'It costs little and is fair'),
        ],
        if (!may)
          Mid(
            p.winner != null
                ? 'It has been decided.'
                : 'You can vote when it closes.',
            F.sm,
          ),
      ],
      foot: [
        if (may)
          Builder(
            builder: (context) => Btn(
              'VOTE FOR IT',
              _at == null
                  ? null
                  : () async {
                      final done = await client.problem.decide(
                        p.id,
                        _at!,
                        _why.text,
                      );
                      ref
                        ..invalidate(entriesProvider(p.id))
                        ..invalidate(problemsProvider);
                      if (!context.mounted) return;
                      toast(context, done ? 'It is decided.' : 'Counted.');
                      if (done) shut(context);
                    },
            ),
          ),
      ],
    );
  }
}
