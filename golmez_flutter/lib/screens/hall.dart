import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'shop.dart';
import 'arrive.dart';
import 'card.dart';
import 'home.dart';
import 'judge.dart';
import 'make.dart';
import 'plans.dart';
import 'table_page.dart';

/// Several tables with one topic. The view comes again after every change, and
/// the line is picked up again when it falls.
final hallProvider = StreamProvider.autoDispose.family<HallView, int>((
  ref,
  id,
) async* {
  var on = true;
  ref.onDispose(() => on = false);
  while (on) {
    try {
      await for (final v in client.hall.watch(id)) {
        yield v;
      }
    } on TableException {
      rethrow; // closed, or no longer ours
    } catch (_) {
      // The line fell. Try again below.
    }
    await Future<void>.delayed(const Duration(seconds: 2));
  }
}, retry: (_, _) => null);

void hallAt(BuildContext context, int id) =>
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => Scaffold(body: HallPage(id))),
      (r) => r.isFirst,
    );

/// What a table is doing, and never what it is saying.
String hallWord(HallPeek t) => t.done
    ? 'Sealed'
    : switch (t.phase) {
        null || Phase.lobby => 'Sitting down',
        Phase.topic || Phase.think => 'Thinking',
        Phase.talk => 'Talking',
        Phase.pick || Phase.shape || Phase.make => 'Making',
        Phase.closed => 'Gone home',
        _ => 'Sealed',
      };

double hallPart(HallPeek t) {
  if (t.done) return 1;
  final (from, to) = switch (t.phase) {
    null || Phase.lobby => (0.0, 0.0),
    Phase.topic || Phase.think => (0.05, 0.15),
    Phase.talk => (0.15, 0.55),
    Phase.pick || Phase.shape => (0.55, 0.65),
    Phase.make => (0.65, 0.92),
    Phase.closed => (0.0, 0.0),
    _ => (1.0, 1.0),
  };
  final a = t.startedMs, b = t.endsMs;
  if (a == null || b == null || b <= a) return from;
  return from + (to - from) * ((serverNow() - a) / (b - a)).clamp(0, 1);
}

String _clock(HallPeek t) {
  final s = t.endsMs == null || t.done
      ? 0
      : max(0, (t.endsMs! - serverNow()) ~/ 1000);
  return s == 0 ? '' : '${s ~/ 60}:${'${s % 60}'.padLeft(2, '0')}';
}

/// The best plan first: the table's chai and the owl count half each.
List<HallPeek> ranked(HallView v) {
  int sum(HallPeek t) => (t.warmth ?? 50) + (t.plan?.score ?? 0);
  final all = v.tables.where((t) => t.plan != null).toList();
  if (v.stage == HallStage.scores) all.sort((a, b) => sum(b) - sum(a));
  return all;
}

// ---------------------------------------------------------------- opening

class NewHallPage extends StatefulWidget {
  const NewHallPage({super.key, this.topic});
  final TopicCard? topic;
  @override
  State<NewHallPage> createState() => _NewHallPageState();
}

class _NewHallPageState extends State<NewHallPage> {
  late final _text = TextEditingController(text: widget.topic?.text);
  Pace _pace = Pace.quick;
  DateTime? _at;
  int _people = 30;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _day() async {
    final now = DateTime.now();
    final day = await showDatePicker(
      context: context,
      initialDate: _at ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_at ?? DateTime(2026, 1, 1, 15)),
    );
    if (time == null || !mounted) return;
    setState(
      () => _at = day.add(Duration(hours: time.hour, minutes: time.minute)),
    );
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('A HALL'),
    children: [
      const Mid('Many tables, one topic, one code.', F.bd, w: 700),
      const Sc('The topic'),
      Field(
        _text,
        max: 160,
        lines: 3,
        hint: 'How do we make two canteen queues into one?',
        counter: true,
      ),
      Builder(
        builder: (context) => Quiet('Spin one for us', () async {
          final t = await client.topic.spin(TopicSize.campus);
          _text.text = t.text;
        }),
      ),
      const Sc('How long?'),
      Seg(
        const {
          Pace.demo: '3 min',
          Pace.quick: '6 min',
          Pace.full: '17 min',
          Pace.deep: '47 min',
        },
        _pace,
        (p) => setState(() => _pace = p),
      ),
      const Sc('When?'),
      R(
        _at == null ? 'Now' : dayAndTime(_at!),
        icon: FontAwesomeIcons.calendarWeek,
        sub: _at == null ? 'Or pick a day and time' : 'Tap to change',
        onTap: _day,
      ),
      if (_at != null) ...[
        Sc('About how many people?', right: '$_people'),
        Seg(
          const {15: '15', 30: '30', 60: '60', 120: '120'},
          _people,
          (n) => setState(() => _people = n),
        ),
        Quiet('Open it now instead', () => setState(() => _at = null)),
      ],
      const Gap(3),
      const Note(
        'You walk between the tables, so you do not sit at one. Eight '
        'people are free, and your guests never pay.',
      ),
    ],
    foot: [
      Builder(
        builder: (context) => ListenableBuilder(
          listenable: _text,
          builder: (_, _) => Btn(
            _at == null ? 'OPEN THE HALL' : 'PLAN THE HALL',
            _text.text.trim().length < 8
                ? null
                : () async {
                    final h = await client.hall.open(
                      _text.text,
                      _pace,
                      _at?.toUtc(),
                      _at == null ? null : _people,
                    );
                    if (context.mounted) hallAt(context, h.id);
                  },
          ),
        ),
      ),
    ],
  );
}

// ----------------------------------------------------------------- events

/// "Mon 4 Jan, 3:00 pm".
String dayAndTime(DateTime t) {
  t = t.toLocal();
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
  return '${days[t.weekday - 1]} ${t.day} ${months[t.month - 1]}, '
      '$h:${'${t.minute}'.padLeft(2, '0')} ${t.hour < 12 ? 'am' : 'pm'}';
}

final eventsProvider = FutureProvider.autoDispose<List<HallEvent>>(
  (ref) => client.hall.events(),
);

/// The host's halls: coming, running and done.
class EventsPage extends ConsumerWidget {
  const EventsPage({super.key, this.topic});
  final TopicCard? topic;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(eventsProvider);
    final list = all.value ?? const <HallEvent>[];
    int sum(int Function(HallEvent) f) => list.fold(0, (n, e) => n + f(e));
    final scores = [for (final e in list) ?e.score];
    return Page56(
      sky: Sky.dawn,
      head: const Bar('YOUR HALLS'),
      children: [
        if (all.hasError)
          R(
            'The list did not load',
            icon: FontAwesomeIcons.arrowsRotate,
            sub: 'Tap to try again',
            onTap: () => ref.invalidate(eventsProvider),
          ),
        for (final e in list)
          R(
            e.topic,
            icon: e.stage == HallStage.closed
                ? FontAwesomeIcons.chartPie
                : FontAwesomeIcons.calendarWeek,
            on: e.stage != HallStage.closed,
            sub:
                '${dayAndTime(e.at)}. ${e.people} people'
                '${e.tables == 0 ? '' : ', ${e.tables} tables'}',
            right: switch (e.stage) {
              HallStage.closed => e.score == null ? null : '${e.score}',
              HallStage.seating => e.planned ? 'Ready' : 'Open',
              _ => 'Live',
            },
            onTap: () => e.stage == HallStage.closed
                ? go(context, HallReportPage(e.id, e.topic))
                : hallAt(context, e.id),
          ),
        if (list.isEmpty && !all.isLoading && !all.hasError) ...[
          const Gap(12),
          const Mid('No hall yet', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'For a class, a college or a team. Open one now or plan it for '
            'another day.',
            F.bd,
            w: 700,
          ),
        ],
        if (sum((e) => e.plans) > 0) ...[
          const Gap(2),
          Builder(
            builder: (context) => Row(
              spacing: context.u,
              children: [
                for (final (n, what) in [
                  ('${sum((e) => e.plans)}', 'PLANS'),
                  ('${sum((e) => e.worked)}', 'WORKED'),
                  (
                    scores.isEmpty
                        ? '–'
                        : '${(scores.reduce((a, b) => a + b) / scores.length).round()}',
                    'USUAL SCORE',
                  ),
                ])
                  Expanded(
                    child: Pan(
                      pad: const EdgeInsets.symmetric(vertical: 1.6),
                      child: Builder(
                        builder: (context) => Column(
                          children: [
                            Tx.al(n, F.hd),
                            FittedBox(
                              child: Tx(what, F.cap, color: context.slate),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
      foot: [
        Btn('NEW HALL', () => go(context, NewHallPage(topic: topic))),
      ],
    );
  }
}

// ------------------------------------------------------------------- page

class HallPage extends ConsumerWidget {
  const HallPage(this.id, {super.key});
  final int id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hall = ref.watch(hallProvider(id));
    if (hall.hasError) {
      return Page56(
        sky: Sky.starry,
        floor: 46,
        back: (p) => p.sideTable(28, 72, 20),
        children: [
          const Gap(16),
          const Mid('The hall is closed', F.ti, slab: true),
          const Gap(2),
          Mid(wordsFor(hall.error!), F.bd, w: 700),
        ],
        foot: [Btn('BACK TO THE TERRACE', () => Navigator.of(context).pop())],
      );
    }
    final v = hall.value;
    if (v == null) return const Splash();
    return Ticking(
      (_) => v.iHost
          ? HallDesk(v)
          : switch (v.stage) {
              HallStage.seating => _Waiting(v),
              HallStage.working => HallGuest(v),
              _ => HallCompare(v),
            },
    );
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting(this.v);
  final HallView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 60,
    head: Bar('HALL ${v.code}'),
    children: [
      TopicPan(v.topic.text),
      const Gap(4),
      _Crowd(v),
      const Gap(3),
      Mid(
        v.count == 1 ? 'You are the first' : '${v.count} are here',
        F.ti,
        slab: true,
      ),
      const Gap(1),
      Mid(
        v.startsAt != null && v.startsAt!.isAfter(DateTime.now())
            ? 'It begins ${dayAndTime(v.startsAt!)}. Come back with the same '
                  'code.'
            : 'The host will find you a table.',
        F.sm,
        w: 700,
      ),
    ],
    foot: [
      Builder(
        builder: (context) => Btn.bone('Leave quietly', () async {
          final nav = Navigator.of(context);
          await client.hall.leave(v.id);
          nav.popUntil((r) => r.isFirst);
        }),
      ),
    ],
  );
}

class _Crowd extends StatelessWidget {
  const _Crowd(this.v);
  final HallView v;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    spacing: 1.4 * context.u,
    runSpacing: 1.4 * context.u,
    children: [for (final p in v.people) Face(p.person, 3, label: p.nickname)],
  );
}

/// Which table is mine, and after that how far everyone is.
class HallGuest extends StatefulWidget {
  const HallGuest(this.v, {super.key, this.all = false});
  final HallView v;
  final bool all;
  @override
  State<HallGuest> createState() => _HallGuestState();
}

class _HallGuestState extends State<HallGuest> {
  late bool _all = widget.all;
  HallView get v => widget.v;

  Future<void> _sit(BuildContext context) async {
    final id = await client.hall.sit(v.id);
    if (context.mounted) sitAt(context, id);
  }

  @override
  Widget build(BuildContext context) {
    final n = v.myTable!;
    if (_all) {
      return Page56(
        sky: Sky.sunny,
        floor: 26,
        head: Bar('ALL TABLES', onLeft: () => setState(() => _all = false)),
        children: [
          HallGrid(v),
          const Gap(2),
          Mid('You are at table $n', F.sm),
        ],
        foot: [
          Builder(
            builder: (context) => Btn('BACK TO MY TABLE', () => _sit(context)),
          ),
        ],
      );
    }
    return Page56(
      sky: Sky.dawn,
      floor: 32,
      head: const Bar(''),
      children: [
        Shout('TABLE $n', 18),
        Round(
          60,
          seats: [
            for (final p in v.people)
              Sitter(p.person, p.nickname, id: p.playerId),
          ],
        ),
        const Mid('Hold your phone up. They will find you.', F.bd, slab: true),
        if (v.message case final m?) ...[
          const Gap(2),
          Note(m, icon: FontAwesomeIcons.bullhorn),
        ],
      ],
      foot: [
        Builder(
          builder: (context) => Btn('I AM HERE', () => _sit(context)),
        ),
        Quiet('See all tables', () => setState(() => _all = true)),
      ],
    );
  }
}

/// Little tables with their stage and nothing they say.
class HallGrid extends StatelessWidget {
  const HallGrid(this.v, {super.key});
  final HallView v;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    spacing: 2 * context.u,
    runSpacing: 2 * context.u,
    children: [
      for (final t in v.tables)
        Semantics(
          label: 'Table ${t.n}: ${hallWord(t)}',
          excludeSemantics: true,
          child: SizedBox(
            width: 22 * context.u,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Art(18, 18, (p) => p.table(9, 9, 7.4)),
                    Tx.al('${t.n}', 13, color: context.c.n800),
                  ],
                ),
                const Gap(1),
                Mid(hallWord(t), F.sm, slab: true),
                const Gap(1),
                Meter(hallPart(t), h: 2),
              ],
            ),
          ),
        ),
    ],
  );
}

// ---------------------------------------------------------------- compare

/// Chai glass and star: what the hall poured and what the owl said.
class _Two extends StatelessWidget {
  const _Two(this.t);
  final HallPeek t;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 1.2 * context.u,
    children: [
      Ic(FontAwesomeIcons.mugHot, F.cap, color: h800),
      Tx.al('${t.warmth ?? '–'}', F.md, color: context.c.n800),
      Ic(FontAwesomeIcons.solidStar, F.cap, color: h600),
      Tx.al('${t.plan?.score ?? '–'}', F.md, color: context.c.n800),
    ],
  );
}

class HallCompare extends StatelessWidget {
  const HallCompare(this.v, {super.key});
  final HallView v;
  @override
  Widget build(BuildContext context) {
    final list = ranked(v), scores = v.stage == HallStage.scores;
    final left = list.where((t) => t.n != v.myTable && t.myPour == null);
    return Page56(
      sky: Sky.starry,
      head: Bar(list.length == 1 ? 'ONE PLAN' : '${list.length} PLANS'),
      children: [
        for (final (i, t) in list.indexed)
          Builder(
            builder: (context) => R(
              t.plan!.title,
              icon: FontAwesomeIcons.diagramProject,
              on: scores && i == 0,
              sub: t.n == v.myTable ? 'Table ${t.n}, yours' : 'Table ${t.n}',
              rightWidget: scores
                  ? _Two(t)
                  : t.myPour == null
                  ? null
                  : Art(6, 8, (p) => p.chai(3, 7, 2.2, t.myPour!.toDouble())),
              onTap: () => go(context, HallPlanPage(v.id, t.n)),
            ),
          ),
        const Gap(2),
        Mid(
          scores
              ? 'The two numbers often disagree. Talk about it.'
              : left.isEmpty
              ? 'All poured. The owl speaks last.'
              : 'Open the others and pour for them.',
          F.sm,
        ),
      ],
      foot: [
        Builder(
          builder: (context) => scores
              ? Btn(
                  'OPEN THE WINNER',
                  () => go(context, HallPlanPage(v.id, list.first.n)),
                )
              : left.isEmpty
              ? const Btn('WAITING FOR THE OWL', null)
              : Btn(
                  'POUR FOR TABLE ${left.first.n}',
                  () => go(context, HallPlanPage(v.id, left.first.n)),
                ),
        ),
      ],
    );
  }
}

class HallPlanPage extends ConsumerWidget {
  const HallPlanPage(this.id, this.n, {super.key});
  final int id, n;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(hallProvider(id)).value;
    final t = v?.tables.where((t) => t.n == n).firstOrNull;
    return t?.plan == null ? const Splash() : HallPlan(v!, t!);
  }
}

class HallPlan extends StatelessWidget {
  const HallPlan(this.v, this.t, {super.key});
  final HallView v;
  final HallPeek t;
  @override
  Widget build(BuildContext context) {
    final p = t.plan!;
    final canPour =
        v.stage == HallStage.pouring && !v.iHost && t.n != v.myTable;
    return Page56(
      sky: Sky.starry,
      head: Bar('TABLE ${t.n}'),
      children: [
        SizedBox(
          height: 66 * unitOf(context),
          child: PlanSheet(
            title: p.title,
            shape: p.shape,
            pieces: p.pieces,
            stars: p.verdict == null ? null : p.stars,
          ),
        ),
        const Gap(2),
        if (canPour) ...[
          const Mid('Would you try this plan?', F.bd, slab: true),
          const Gap(1.5),
          Builder(
            builder: (context) => Five(t.myPour, (n) async {
              try {
                await client.hall.pour(v.id, t.n, n);
              } catch (e) {
                if (context.mounted) toast(context, wordsFor(e));
              }
            }),
          ),
          const Gap(1),
          const Mid('Nobody sees what you poured.', F.cap),
        ] else if (v.stage == HallStage.pouring)
          Mid(
            t.n == v.myTable
                ? 'Your own plan. The others pour for it.'
                : '${t.pours} have poured',
            F.sm,
          ),
        if (p.verdict case final x?) ...[
          Mid(
            t.warmth == null
                ? 'The owl gave it ${x.score}'
                : 'The hall poured ${t.warmth}, the owl gave ${x.score}',
            F.md,
            slab: true,
          ),
          const Gap(2),
          BestWeakest(x, p.pieces),
        ],
      ],
      foot: [
        Builder(
          builder: (context) => Btn(
            canPour && t.myPour == null ? 'LATER' : 'BACK TO THE PLANS',
            () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------- desk

/// The host's side: one card for each table, a line to all, one more minute.
class HallDesk extends StatelessWidget {
  const HallDesk(this.v, {super.key});
  final HallView v;

  /// More than eight need a bigger house first; then they sit down at once.
  Future<void> _seatAll(BuildContext context) async {
    try {
      await client.hall.seatEveryone(v.id);
    } on TableException catch (e) {
      if (e.code != 'needs_house' || !context.mounted) rethrow;
      if (await go<bool>(context, CrowdPage(v.count)) ?? false) {
        await client.hall.seatEveryone(v.id);
      }
    }
  }

  void _relay(BuildContext context) {
    final can =
        v.tables.length > 1 && v.tables.every((t) => t.phase == Phase.make);
    sheet<void>(
      context,
      (context) => [
        const Mid('Swap the plans?', F.ti, slab: true),
        const Gap(1),
        Mid(
          can
              ? 'Each table finishes the plan of the next. Only once.'
              : 'You can when every table is making its plan.',
          F.bd,
          w: 700,
        ),
        const Gap(3),
        if (can)
          Btn('SWAP THEM', () async {
            final nav = Navigator.of(context);
            await client.hall.swap(v.id);
            nav.pop();
          }),
        Btn.bone('Not now', () => shut(context)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final seating = v.stage == HallStage.seating;
    final done = v.tables.where((t) => t.done).length;
    final about = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CodePlates(
          v.code,
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: joinLink(v.code)));
            if (context.mounted) toast(sheetContext(context), 'Link copied.');
          },
        ),
        const Gap(1.5),
        const Mid('One code for the whole hall', F.sm, w: 700),
        const Gap(2),
        TopicPan(v.topic.text),
        const Gap(2),
        if (seating && v.startsAt != null)
          Builder(
            builder: (context) => R(
              dayAndTime(v.startsAt!),
              icon: FontAwesomeIcons.calendarWeek,
              sub:
                  'About ${v.expected} people, '
                  '${((v.expected ?? 8) + 7) ~/ 8} tables. Tap to call it off',
              onTap: () => sheet<void>(
                context,
                (context) => [
                  const Mid('Call this hall off?', F.ti, slab: true),
                  const Gap(3),
                  Btn('KEEP IT', () => shut(context)),
                  Btn.bone('Call it off', () async {
                    final nav = Navigator.of(context);
                    await client.hall.cancel(v.id);
                    nav.popUntil((r) => r.isFirst);
                  }),
                ],
              ),
            ),
          ),
        Builder(
          builder: (context) => Wrap(
            alignment: WrapAlignment.center,
            spacing: 5 * context.u,
            runSpacing: 2 * context.u,
            children: [
              if (seating)
                Prop(
                  'Invite',
                  11,
                  stood(FontAwesomeIcons.envelope),
                  label: 'Copy the invitation',
                  onTap: () async {
                    await Clipboard.setData(
                      ClipboardData(
                        text:
                            '${v.topic.text} '
                            '${v.startsAt == null ? '' : '${dayAndTime(v.startsAt!)}. '}'
                            'Code ${v.code}: ${joinLink(v.code)}',
                      ),
                    );
                    if (context.mounted) toast(context, 'Copied.');
                  },
                ),
              Prop(
                'Big screen',
                11,
                stood(FontAwesomeIcons.tv),
                label: 'Put it on a big screen',
                onTap: () => go(context, PairPage.hall(v.id)),
              ),
              if (!seating)
                Prop(
                  'Tell all',
                  11,
                  stood(FontAwesomeIcons.bullhorn),
                  label: 'Send a line to every phone',
                  onTap: () => _tell(context),
                ),
              if (v.stage == HallStage.working)
                Prop(
                  'One minute',
                  11,
                  stood(FontAwesomeIcons.clock),
                  label: 'One more minute for all, twice at most',
                  onTap: () => _minute(context, null),
                ),
              if (v.stage == HallStage.working && !v.swapped)
                Prop(
                  'Swap',
                  11,
                  stood(FontAwesomeIcons.shuffle),
                  label: 'Relay: swap the plans',
                  onTap: () => _relay(context),
                ),
              if (v.stage.index >= HallStage.pouring.index)
                Prop(
                  'Report',
                  11,
                  stood(FontAwesomeIcons.chartPie),
                  label: 'The report: who spoke, and how evenly',
                  onTap: () => go(context, HallReportPage(v.id, v.topic.text)),
                ),
            ],
          ),
        ),
      ],
    );
    return Page56(
      sky: seating
          ? Sky.dawn
          : v.stage == HallStage.working
          ? Sky.sunny
          : Sky.starry,
      head: Bar(
        seating
            ? 'YOUR HALL'
            : v.stage == HallStage.working
            ? '$done OF ${v.tables.length} SEALED'
            : 'COMPARE PLANS',
      ),
      side: about,
      children: [
        if (seating && !splits(context)) ...[about, const Gap(2)],
        if (seating) ...[
          Mid(
            v.count == 0 ? 'Nobody yet' : '${v.count} are here',
            F.ti,
            slab: true,
          ),
          const Gap(3),
          Builder(builder: (_) => _Crowd(v)),
        ] else
          LayoutBuilder(
            builder: (context, box) {
              final u = context.u, two = box.maxWidth > 84 * u;
              return Wrap(
                spacing: 2 * u,
                children: [
                  for (final t
                      in v.stage == HallStage.working ? v.tables : ranked(v))
                    SizedBox(
                      width: two ? (box.maxWidth - 2.1 * u) / 2 : box.maxWidth,
                      child: v.stage == HallStage.working
                          ? _live(context, t)
                          : _plan(context, t),
                    ),
                ],
              );
            },
          ),
        // While they play the tables come first.
        if (!seating && !splits(context)) ...[const Gap(2), about],
      ],
      foot: [
        Builder(
          builder: (context) => switch (v.stage) {
            HallStage.seating => Btn(
              v.count < 2 ? 'WAITING FOR PEOPLE' : 'SEAT ALL ${v.count}',
              v.count < 2 ? null : () => _seatAll(context),
            ),
            HallStage.working => Btn(
              'SHOW THE PLANS',
              done == 0
                  ? null
                  : done == v.tables.length
                  ? () => client.hall.next(v.id)
                  : () => _early(context, v.tables.length - done),
            ),
            HallStage.pouring => Btn(
              "TURN OVER THE OWL'S SCORES",
              () => client.hall.next(v.id),
            ),
            _ => Btn('CLOSE THE HALL', () => _close(context)),
          },
        ),
      ],
    );
  }

  Widget _live(BuildContext context, HallPeek t) => R(
    'Table ${t.n}: ${hallWord(t)}',
    face: t.people.firstOrNull,
    sub: [
      '${t.people.length} people',
      if (_clock(t).isNotEmpty) _clock(t),
      if (t.phase == Phase.talk)
        t.silent == 0 ? 'all have spoken' : '${t.silent} have not spoken',
    ].join(', '),
    rightWidget: SizedBox(
      width: 12 * context.u,
      child: Meter(hallPart(t), h: 2),
    ),
    onTap: t.phase == Phase.talk || t.phase == Phase.make
        ? () => _minute(context, t.n)
        : null,
  );

  Widget _plan(BuildContext context, HallPeek t) => R(
    t.plan!.title,
    face: t.people.firstOrNull,
    sub: 'Table ${t.n}, ${t.pours} poured',
    rightWidget: v.stage == HallStage.scores ? _Two(t) : null,
    onTap: () => go(context, HallPlanPage(v.id, t.n)),
  );

  Future<void> _tell(BuildContext context) => sheet(
    context,
    (context) => [
      const Mid('One line to everyone', F.ti, slab: true),
      const Gap(3),
      LineEdit(
        start: '',
        max: 120,
        hint: 'Two minutes left. Finish your last box.',
        save: 'SEND',
        onSave: (t) => client.hall.message(v.id, t),
      ),
    ],
  );

  Future<void> _minute(BuildContext context, int? n) => sheet(
    context,
    (context) => [
      Mid(
        n == null ? 'A minute for every table?' : 'A minute for table $n?',
        F.ti,
        slab: true,
      ),
      const Gap(3),
      Btn('GIVE IT', () async {
        final given = await client.hall.addMinute(v.id, n);
        if (!context.mounted) return;
        toast(
          context,
          given == 0 ? 'No table can use it now.' : 'Given to $given.',
        );
        shut(context);
      }),
    ],
  );

  Future<void> _early(BuildContext context, int left) => sheet(
    context,
    (context) => [
      Mid(
        left == 1 ? 'One table is still busy' : '$left tables are still busy',
        F.ti,
        slab: true,
      ),
      const Gap(2),
      const Mid('Their plans appear when they are sealed.', F.sm, w: 700),
      const Gap(3),
      Btn('WAIT FOR THEM', () => shut(context)),
      Btn.bone('Show the plans now', () async {
        await client.hall.next(v.id);
        if (context.mounted) shut(context);
      }),
    ],
  );

  Future<void> _close(BuildContext context) => sheet(
    context,
    (context) => [
      const Mid('Say good night?', F.ti, slab: true),
      const Gap(2),
      const Mid(
        'Everyone keeps their own plan. Save the report first if you want it.',
        F.sm,
        w: 700,
      ),
      const Gap(3),
      Btn('CLOSE THE HALL', () async {
        final nav = Navigator.of(context);
        await client.hall.next(v.id);
        nav.popUntil((r) => r.isFirst);
      }),
    ],
  );
}

// ----------------------------------------------------------------- report

class HallReportPage extends StatefulWidget {
  const HallReportPage(this.id, this.topic, {super.key, this.report});
  final int id;
  final String topic;
  final HallReport? report;
  @override
  State<HallReportPage> createState() => _HallReportPageState();
}

class _HallReportPageState extends State<HallReportPage> {
  final _paper = GlobalKey();
  late HallReport? _r = widget.report;
  Object? _error;

  @override
  void initState() {
    super.initState();
    if (_r == null) _load();
  }

  Future<void> _load() async {
    try {
      final r = await client.hall.report(widget.id);
      if (mounted) setState(() => _r = r);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = _r;
    return Page56(
      sky: Sky.starry,
      head: const Bar('REPORT'),
      children: [
        if (r == null)
          Mid(_error == null ? 'Counting' : wordsFor(_error!), F.bd)
        else
          RepaintBoundary(
            key: _paper,
            child: Pan(
              pad: const EdgeInsets.all(3.4),
              child: Builder(builder: (context) => _sheet(context, r)),
            ),
          ),
      ],
      foot: [
        Builder(
          builder: (context) => Btn(
            'MAKE A PDF',
            r == null
                ? null
                : () => sendPaper(
                    context,
                    _paper,
                    title: 'Report: ${widget.topic}',
                    pdf: true,
                  ),
          ),
        ),
      ],
    );
  }

  Widget _sheet(BuildContext context, HallReport r) {
    final u = context.u;
    final most = r.kinds.values.fold(1, max);
    Widget row(String name, double part, String n, Color color) => Row(
      spacing: 1.6 * u,
      children: [
        SizedBox(width: 13 * u, child: Tx(name, F.cap)),
        Expanded(child: Meter(part, h: 2.2, color: color)),
        SizedBox(
          width: 6 * u,
          child: Tx.al(n, F.sm, align: TextAlign.right),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 1.6 * u,
      children: [
        Mid(widget.topic, F.md, slab: true),
        for (final pair in [
          [('PEOPLE', r.people), ('SPOKE', r.spoke)],
          [('CHITS', r.chits), ('USED IN PLANS', r.used)],
        ])
          Row(
            children: [
              for (final (name, n) in pair)
                Expanded(
                  child: Column(
                    children: [
                      Tx.al('$n', F.hu),
                      Tx(name, F.cap, color: context.slate),
                    ],
                  ),
                ),
            ],
          ),
        Mid('Usual score: ${r.score ?? '–'} of 100', F.sm),
        const Sc('How evenly each table shared the talk'),
        for (final (i, e) in r.even.indexed)
          row('Table ${i + 1}', (e ?? 0) / 100, '${e ?? '–'}', h400),
        const Mid('100 means everyone spoke equally often', F.cap, w: 700),
        const Sc('Kinds of chit'),
        for (final k in ChitKind.values)
          row(
            '${kindNames[k]}s',
            (r.kinds[k.name] ?? 0) / most,
            '${r.kinds[k.name] ?? 0}',
            context.c.j400,
          ),
      ],
    );
  }
}
