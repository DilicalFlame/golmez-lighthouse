import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'circle.dart';
import 'hall.dart';
import 'judge.dart';
import 'kinds.dart';
import 'make.dart';
import 'open.dart';
import 'talk.dart';
import 'topics.dart';

/// The table. The server says which phase it is; this only shows it.
class TablePage extends ConsumerWidget {
  const TablePage(this.id, {super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final link = ref.watch(tableProvider(id));
    final v = link.view;
    // The table does not wait for an open sheet: when it moves on, or when it
    // is my turn, whatever lies on top is closed.
    ref.listen(tableProvider(id), (old, now) {
      final a = old?.view, b = now.view;
      if (a == null || b == null) return;
      final myTurn = b.turn?.playerId == b.meId && a.turn?.id != b.turn?.id;
      // The lobby and the topic page show the line themselves.
      if (b.notice != null &&
          b.notice != a.notice &&
          b.phase != Phase.closed &&
          b.phase.index > Phase.topic.index) {
        toast(sheetContext(context), b.notice!);
      }
      if (a.phase != b.phase ||
          a.paused != b.paused ||
          (b.turn != null && myTurn)) {
        Navigator.of(context).popUntil(
          (r) => r.isFirst || r.settings.name == tableRoute,
        );
      }
    });
    if (link.gone != null || (v != null && v.me == null && !v.guest)) {
      return Page56(
        sky: Sky.gloomy,
        floor: 40,
        children: [
          const Gap(38),
          const Mid('The table is gone', F.ti, slab: true),
          const Gap(2),
          Mid(link.gone ?? 'You have left this table.', F.bd, w: 700),
        ],
        foot: [Btn('BACK TO THE TERRACE', () => Navigator.of(context).pop())],
      );
    }
    tableLook = v?.look ?? 'roof';
    tableCup = v?.cup ?? 'glass';
    if (v == null || link.lost) return _Lost(v?.me?.person ?? 2, v != null);
    return PopScope(
      canPop: v.phase == Phase.closed,
      onPopInvokedWithResult: (did, _) {
        if (!did) leaveSheet(context, v);
      },
      child: Ticking((context) => v.paused ? PausedPage(v) : _phase(v, link)),
    );
  }

  Widget _phase(TableView v, Link link) => switch (v.phase) {
    _ when v.guest => GuestPage(v, link.caption),
    _ when signOf(v) != null => SignPage(v, signOf(v)!),
    Phase.lobby => LobbyPage(v),
    Phase.topic when v.debate != null => DebateSidesPage(v),
    Phase.topic when v.fix != null => FixPage(v),
    Phase.topic => _TopicLands(v),
    Phase.think => ThinkPage(v),
    Phase.talk when v.debate != null => DebateTalkPage(v, link.caption),
    Phase.talk => TalkPage(v, link.caption),
    Phase.pick => PickPage(v),
    Phase.shape => ShapePage(v),
    Phase.make => MakePage(v, link.hands),
    Phase.seal => SealPage(v),
    Phase.judging => JudgingPage(v),
    Phase.ownPour => OwnPourPage(v),
    Phase.result when v.debate != null => DebateResultPage(v),
    Phase.result => ResultPages(v, key: ValueKey(v.round)),
    Phase.closed => ClosedPage(v),
  };
}

/// For its first moments every page says what happens now, and why. The server
/// starts the clock after it.
(String, String)? signOf(TableView v) =>
    v.debate != null || v.paused || v.startedMs + 2500 <= serverNow()
    ? null
    : signFor(v);

(String, String)? signFor(TableView v) {
  final secs = ((v.endsMs ?? 0) - v.startedMs) ~/ 1000 - 2;
  final time = secs < 120 ? '$secs seconds' : '${secs ~/ 60} minutes';
  final votes = v.shapeVotes[v.shape?.name] ?? 0;
  String name(PlanShape? s) => shapes[s]?.$2 ?? '';
  return switch (v.phase) {
    Phase.think => ('THINK ALONE', 'Write what you would say. It is private.'),

    Phase.talk => ('LET US TALK', 'One at a time, $time together'),
    Phase.pick => ('KEEP THREE', 'The talk is over. Which ideas go on?'),
    Phase.shape when v.tied != null => (
      'EQUAL!',
      '${v.tied!.map(name).join(' or ')}? Vote once more',
    ),
    Phase.shape => ('WHAT SHALL WE MAKE?', 'Most votes win'),
    Phase.make when v.notYetUsed => ('NOT YET', 'Thirty more seconds'),
    Phase.make when v.fix != null => ('MEND IT', 'You have $time'),
    Phase.make => (
      name(v.shape).toUpperCase(),
      v.byLot
          ? 'Equal again, so a coin chose it'
          : votes == 0
          ? 'Nobody voted, so we take the usual one'
          : '$votes of ${v.seats.length} chose it',
    ),
    Phase.seal => ('READ IT', 'Then seal it, or say not yet'),
    _ => null,
  };
}

class SignPage extends StatelessWidget {
  const SignPage(this.v, this.sign, {super.key});
  final TableView v;
  final (String, String) sign;
  @override
  Widget build(BuildContext context) => Page56(
    sky: switch (v.phase) {
      Phase.think => Sky.dawn,
      Phase.talk => Sky.sunny,
      _ => Sky.sunset,
    },
    floor: 40,
    head: Bar('', left: const SizedBox(), right: StopBtn(v)),
    children: [
      const Gap(4),
      if (v.phase == Phase.make && v.shape != null && !v.notYetUsed)
        Center(child: Pic(shapes[v.shape]!.$1, 22))
      else
        const Gap(22),
      const Gap(3),
      Semantics(
        liveRegion: true,
        child: PopIn(child: Shout(sign.$1, 11, color: c050)),
      ),
      const Gap(2),
      Mid(sign.$2, F.md, slab: true),
      const Gap(2),
      Round(
        50,
        r: 13,
        ring: 18.5,
        seats: sitters(v.seats),
        onTap: (i) => chairSheet(context, v, v.seats[i]),
      ),
    ],
  );
}

class ClosedPage extends StatelessWidget {
  const ClosedPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.starry,
    floor: 46,
    back: (p) => p.sideTable(28, 72, 20),
    children: [
      const Gap(18),
      const Mid('Good night', F.hu, slab: true),
      if (v.notice != null) ...[const Gap(3), Mid(v.notice!, F.bd, w: 700)],
    ],
    foot: [Btn('BACK TO THE TERRACE', () => Navigator.of(context).pop())],
  );
}

class _Lost extends StatelessWidget {
  const _Lost(this.person, this.had);
  final int person;
  final bool had;
  @override
  Widget build(BuildContext context) => Page56(
    sky: had ? Sky.gloomy : Sky.dawn,
    floor: 32,
    back: (p) => p
      ..table(28, 54, 14)
      ..face(person, 28, 74.5, 4.4),
    children: [
      const Gap(12),
      if (had) const Shout('THE SKY CLOUDED OVER', 11, color: c050),
      Gap(had ? 60 : 66),
      Mid(
        had ? 'Reconnecting. Your chair is safe.' : 'Finding your table',
        F.bd,
      ),
      const Gap(3),
      Builder(
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 8 * context.u),
          child: Loop(const Duration(seconds: 2), (_, t) => Meter(t, h: 2.6)),
        ),
      ),
    ],
    foot: [Btn.bone('BACK', () => Navigator.of(context).pop())],
  );
}

class PausedPage extends StatelessWidget {
  const PausedPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.gloomy,
    floor: 40,
    head: Bar('PAUSED', left: const SizedBox(), right: StopBtn(v)),
    children: [
      Round(
        58,
        r: 13,
        ring: 19,
        seats: sitters(v.seats),
        onTap: (i) => chairSheet(context, v, v.seats[i]),
      ),
      if (v.waiting) ...[
        Mid(
          'Waiting for ${v.seats.where((s) => !s.online && s.playerId != v.meId).map((s) => s.nickname).join(' and ')}',
          F.md,
          slab: true,
        ),
        const Gap(1.5),
        const Mid(
          'Their line fell. The clock stands still for three minutes.',
          F.sm,
          w: 700,
        ),
      ] else
        Mid(
          '${v.nameOf(v.hostId)} stopped the clock',
          F.md,
          slab: true,
        ),
    ],
    foot: [
      if (v.iHost && !v.waiting)
        Btn('CARRY ON', () => client.sitting.resume(v.sittingId)),
    ],
  );
}

// ------------------------------------------------------------------ safety

/// Always at the top right: pause, change the topic, report, leave.
class StopBtn extends StatelessWidget {
  const StopBtn(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => RoundBtn(
    FontAwesomeIcons.hand,
    'Pause and help',
    () => stopSheet(context, v),
  );
}

Future<void> stopSheet(BuildContext context, TableView v) {
  final id = v.sittingId;
  const live = {Phase.topic, Phase.think, Phase.talk};
  final clock = v.endsMs != null && v.phase != Phase.judging;
  return sheet(context, (context) {
    Future<void> then(Future<void> f) async {
      await f;
      if (context.mounted) shut(context);
    }

    return [
      const Mid('Pause', F.ti, slab: true),
      const Gap(3),
      if (v.iHost && (v.rules.open || v.rules.hosted))
        R(
          'The audience',
          icon: FontAwesomeIcons.users,
          sub:
              '${v.guests.length} here, '
              '${v.guests.where((g) => g.why != null).length} asking for a '
              'chair',
          onTap: () => go(context, HostRoomPage(id)),
        ),
      if (!v.guest && live.contains(v.phase) && v.canSkip)
        R(
          'Change the topic',
          icon: FontAwesomeIcons.forward,
          sub: 'Nobody sees who asked',
          onTap: () => then(client.topic.skip(id)),
        ),
      if (v.iHost && clock && !v.paused)
        R(
          'Stop the clock',
          icon: FontAwesomeIcons.hand,
          sub: 'Host only',
          onTap: () => then(client.sitting.pause(id)),
        ),
      if (v.iHost &&
          v.debate == null &&
          (v.phase == Phase.talk || v.phase == Phase.make))
        R(
          'One more minute',
          icon: FontAwesomeIcons.clock,
          sub: 'Twice at most',
          onTap: () => then(client.sitting.addMinute(id)),
        ),
      if (v.hallId case final hall?)
        R(
          'The other tables',
          icon: FontAwesomeIcons.tableCellsLarge,
          sub: 'Your chair stays yours',
          onTap: () => go(context, HallPage(hall)),
        ),
      R(
        'Report something',
        icon: FontAwesomeIcons.flag,
        onTap: () => go(context, ReportPage(v)),
      ),
      R(
        'Leave quietly',
        icon: FontAwesomeIcons.doorOpen,
        onTap: () => _leave(context, v),
      ),
    ];
  });
}

Future<void> _leave(BuildContext context, TableView v) async {
  final nav = Navigator.of(context);
  await client.sitting.leave(v.sittingId);
  nav.popUntil((r) => r.isFirst);
}

Future<void> leaveSheet(BuildContext context, TableView v) => sheet(
  context,
  (context) => [
    const Mid('Leave the table?', F.ti, slab: true),
    const Gap(3),
    Btn('STAY', () => Navigator.of(context).pop()),
    Btn.bone('Leave quietly', () => _leave(context, v)),
  ],
);

class ReportPage extends StatefulWidget {
  const ReportPage(this.v, {super.key});
  final TableView v;
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  int _at = 0;
  int? _who;
  final _note = TextEditingController();
  static const _reasons = [
    ('Attacked a person', FontAwesomeIcons.userSlash),
    ('Hateful words', FontAwesomeIcons.commentSlash),
    ('Shared private details', FontAwesomeIcons.userSecret),
    ('Something else', FontAwesomeIcons.ellipsis),
  ];

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.gloomy,
    head: const Bar('REPORT'),
    children: [
      const Mid('What happened?', F.md, slab: true),
      const Gap(3),
      for (final (i, (name, icon)) in _reasons.indexed)
        R(name, icon: icon, on: i == _at, onTap: () => setState(() => _at = i)),
      const Sc('Who? May stay empty'),
      Chips(
        {
          for (final s in widget.v.seats)
            if (s.playerId != widget.v.meId) s.playerId: s.nickname,
        },
        (id) => id == _who,
        (id) => setState(() => _who = _who == id ? null : id),
      ),
      const Gap(2),
      Field(_note, max: 500, lines: 2, hint: 'Anything we should know?'),
      const Gap(2),
      const Note(
        'The last words said at the table are attached. A person reads this within a day.',
      ),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('SEND', () async {
          await client.safety.report(
            widget.v.sittingId,
            _who,
            _reasons[_at].$1,
            _note.text,
          );
          if (!context.mounted) return;
          toast(context, 'Sent. Thank you for looking after the table.');
          shut(context);
        }),
      ),
    ],
  );
}

// ------------------------------------------------------------------ lobby

class LobbyPage extends StatelessWidget {
  const LobbyPage(this.v, {super.key});
  final TableView v;

  Future<void> _suggest(BuildContext context) => go(
    context,
    v.rules.kind == TableKind.debate
        ? DebateTopicsPage(sittingId: v.sittingId)
        : TopicsPage(v.sittingId),
  );

  @override
  Widget build(BuildContext context) {
    final here = v.seats.where((s) => s.online).length;
    final many = v.proposals.length > 1;
    return Page56(
      sky: Sky.dawn,
      floor: 32,
      head: Bar(
        'TABLE ${v.code}',
        left: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.xmark,
            'Leave',
            () => leaveSheet(context, v),
          ),
        ),
        right: Builder(
          builder: (context) => RoundBtn(
            FontAwesomeIcons.userPlus,
            'Call friends',
            () => callSheet(context, v),
          ),
        ),
      ),
      children: [
        CodePlates(v.code, onTap: () => callSheet(context, v)),
        if (v.notice != null) ...[const Gap(2), Mid(v.notice!, F.sm)],
        Round(
          50,
          r: 13.5,
          ring: 19.2,
          seats: sitters(v.seats),
          onTap: (i) => chairSheet(context, v, v.seats[i]),
          on: [chitOn(0, 0, 9, c050, 6)],
        ),
        if (v.hallId == null) _NearHere(v),
        if (v.proposals.isEmpty)
          Mid(
            v.iHost
                ? 'No topic yet. Put one on the table.'
                : '${v.nameOf(v.hostId)} is setting the table',
            F.bd,
          )
        else
          Sc(
            many ? 'Pick one' : 'The topic',
            right: many ? 'Most hands win' : null,
          ),
        for (final t in v.proposals) _Proposal(v, t),
        if (v.proposals.isNotEmpty &&
            v.proposals.length < 3 &&
            v.fix == null &&
            v.hallId == null)
          Quiet('Suggest another', () => _suggest(context)),
        if (v.rules.open || v.rules.hosted) ...[
          const Gap(1),
          Note(
            v.rules.open
                ? 'An open table: anyone may sit. Newcomers hear one turn first.'
                : 'With an audience of up to a hundred. They pour and send '
                      'chits.',
            icon: FontAwesomeIcons.users,
          ),
        ],
        if (_kindNotes[v.rules.kind] case (final icon, final words)) ...[
          const Gap(1),
          Note(words, icon: icon),
        ],
        const Gap(1),
        if (v.iHost)
          Builder(
            builder: (context) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8 * context.u,
              children: [
                Prop(
                  'Big screen',
                  11,
                  stood(FontAwesomeIcons.tv),
                  label: 'Put it on a big screen',
                  onTap: () => go(context, PairPage(v.sittingId)),
                ),
                if (v.rules.kind != TableKind.debate)
                  Prop(
                    v.rules.tota ? 'Tota sits here' : 'Invite Tota',
                    10,
                    (p) => p.tota(5, 11.2, 4.3),
                    on: v.rules.tota,
                    label: v.rules.tota
                        ? 'Tota, the AI seat, is at the table. Send him away'
                        : 'Invite Tota, the AI seat',
                    onTap: () => v.rules.tota
                        ? client.sitting.rules(
                            v.sittingId,
                            v.rules.copyWith(tota: false),
                          )
                        : go(context, TotaPage(v)),
                  ),
              ],
            ),
          ),
      ],
      foot: [
        if (v.proposals.isEmpty)
          Btn(
            v.iHost ? 'CHOOSE A TOPIC' : 'SUGGEST A TOPIC',
            () => _suggest(context),
          )
        else if (v.iHost && v.rules.kind == TableKind.hat && here == 2)
          const Btn('ONE MORE FOR A HAT TABLE', null)
        else if (v.iHost)
          Btn(
            here < 2 ? 'WAITING FOR A FRIEND' : 'START WITH $here',
            here < 2 ? null : () => client.sitting.start(v.sittingId),
          )
        else
          Btn('${v.nameOf(v.hostId).toUpperCase()} WILL START', null),
      ],
    );
  }
}

/// Friends on the same Wi-Fi who have no table yet. One tap calls them over.
class _NearHere extends ConsumerStatefulWidget {
  const _NearHere(this.v);
  final TableView v;
  @override
  ConsumerState<_NearHere> createState() => _NearHereState();
}

class _NearHereState extends ConsumerState<_NearHere> {
  final _called = <int>{};
  @override
  Widget build(BuildContext context) {
    final near = [
      for (final p in ref.watch(nearProvider).value?.people ?? <NearPerson>[])
        if (widget.v.seat(p.playerId) == null) p,
    ];
    if (near.isEmpty) return const SizedBox();
    final u = context.u;
    return Padding(
      padding: EdgeInsets.only(bottom: 2 * u),
      child: Column(
        spacing: 1.2 * u,
        children: [
          const Mid('Also here. Tap to call them over', F.cap),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 2.5 * u,
            runSpacing: 1.5 * u,
            children: [
              for (final p in near.take(8))
                Prop(
                  _called.contains(p.playerId) ? 'Called' : p.nickname,
                  9,
                  (pen) => pen.guy(
                    p.person,
                    4.5,
                    11.3,
                    3.6,
                    pose: _called.contains(p.playerId)
                        ? Pose.cheer
                        : Pose.stand,
                  ),
                  near: true,
                  on: _called.contains(p.playerId),
                  label: 'Call ${p.nickname}',
                  onTap: () async {
                    await client.nearby.call(p.playerId);
                    if (mounted) setState(() => _called.add(p.playerId));
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

const _kindNotes = {
  TableKind.debate: (
    FontAwesomeIcons.bolt,
    'Sprint Debate: two people take sides, the rest pour.',
  ),
  TableKind.hat: (
    FontAwesomeIcons.hatWizard,
    'Hat Table: everyone plays someone and has a secret wish.',
  ),
  TableKind.fixer: (
    FontAwesomeIcons.wrench,
    'Fixer Table: you start from a plan that scored badly.',
  ),
  TableKind.silent: (
    FontAwesomeIcons.microphoneSlash,
    'Silent Table: nobody speaks, everyone types.',
  ),
};

class _Proposal extends StatelessWidget {
  const _Proposal(this.v, this.t);
  final TableView v;
  final TopicCard t;
  @override
  Widget build(BuildContext context) {
    final votes = v.seats.where((s) => s.topicVote == t.id).toList();
    final mine = v.me?.topicVote == t.id;
    return Padding(
      padding: EdgeInsets.only(bottom: 1.2 * unitOf(context)),
      child: Builder(
        builder: (context) => Pan(
          color: mine ? h400 : c050,
          selected: mine,
          label: '${t.text}. ${votes.length} votes',
          onTap: () => mine
              ? go(context, CloserPage(v, t))
              : client.topic.vote(v.sittingId, t.id),
          pad: const EdgeInsets.fromLTRB(3, 2.6, 3, 2),
          child: Builder(
            builder: (context) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 1.4 * context.u,
              children: [
                Tx.al(t.text, F.bd),
                Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 0.3 * context.u,
                        runSpacing: 0.3 * context.u,
                        children: [for (final s in votes) Face(s.person, 2)],
                      ),
                    ),
                    if (mine) Tx('Look closer', F.cap, color: h800),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Who is affected, and when are we done? The host may change both.
class CloserPage extends StatefulWidget {
  const CloserPage(this.v, this.t, {super.key});
  final TableView v;
  final TopicCard t;
  @override
  State<CloserPage> createState() => _CloserPageState();
}

class _CloserPageState extends State<CloserPage> {
  late final _who = TextEditingController(text: widget.t.affected.join(', '));
  late final _done = TextEditingController(text: widget.t.done);

  @override
  void dispose() {
    _who.dispose();
    _done.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('THE TOPIC'),
    children: [
      TopicPan(
        widget.t.soThat == null
            ? widget.t.text
            : '${widget.t.text}, so that ${widget.t.soThat}',
      ),
      const Sc('Who is affected'),
      if (widget.v.iHost)
        Field(_who, max: 120, hint: 'Us, the cat, the monkey')
      else
        Chips({for (final a in widget.t.affected) a: a}, (_) => true, null),
      const Sc('Done means'),
      if (widget.v.iHost)
        Field(_done, max: 120, lines: 2, hint: 'How will we know?')
      else
        Note(widget.t.done),
      const Sc('Size'),
      Chips({0: sizeNames[widget.t.size]!}, (_) => true, null),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('GOOD', () async {
          final who = _who.text
              .split(',')
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList();
          if (widget.v.iHost &&
              (who.join(', ') != widget.t.affected.join(', ') ||
                  _done.text != widget.t.done)) {
            await client.topic.describe(
              widget.v.sittingId,
              widget.t.id,
              who,
              _done.text,
            );
          }
          if (context.mounted) shut(context);
        }),
      ),
    ],
  );
}

Future<void> callSheet(BuildContext context, TableView v) =>
    sheet(context, (context) {
      final link = joinLink(v.code);
      return [
        const Mid('Pull up more chairs', F.ti, slab: true),
        const Gap(3),
        Center(
          child: Pan(
            pad: const EdgeInsets.all(3),
            child: Semantics(
              label: 'A code to scan with a phone camera. Table ${v.code}.',
              child: SizedBox.square(
                dimension: 26 * context.u,
                child: QrImageView(data: link, padding: EdgeInsets.zero),
              ),
            ),
          ),
        ),
        const Gap(2),
        const Mid('Point any phone camera here', F.sm, w: 700),
        const Gap(3),
        R(
          'Copy the link',
          icon: FontAwesomeIcons.link,
          sub: link,
          onTap: () async {
            await Clipboard.setData(
              ClipboardData(
                text: 'Sit down with us on Golmez. Table ${v.code}: $link',
              ),
            );
            if (context.mounted) {
              toast(context, 'Copied. Paste it to your friends.');
            }
          },
        ),
        if (v.phase == Phase.lobby && v.hallId == null)
          Consumer(
            builder: (context, ref, _) => Column(
              children: [
                for (final c
                    in ref.watch(circlesProvider).value ?? const <CircleView>[])
                  R(
                    'Call ${c.name}',
                    icon: FontAwesomeIcons.users,
                    sub: 'They see your table on their terrace',
                    onTap: () async {
                      await client.circle.call(c.id, v.sittingId);
                      if (context.mounted) toast(context, 'Called.');
                    },
                  ),
              ],
            ),
          ),
        if (v.iHost)
          R(
            'Put it on a big screen',
            icon: FontAwesomeIcons.tv,
            onTap: () => go(context, PairPage(v.sittingId)),
          ),
      ];
    });

Future<void> chairSheet(BuildContext context, TableView v, SeatView s) => sheet(
  context,
  (context) {
    Future<void> then(Future<void> f) async {
      await f;
      if (context.mounted) shut(context);
    }

    return [
      Center(child: Art(24, 26, (p) => p.guy(s.person, 12, 25, 7.6))),
      Mid(s.nickname, F.ti, slab: true),
      const Gap(3),
      if (s.playerId == v.meId)
        R(
          'Change how you look',
          icon: FontAwesomeIcons.pen,
          onTap: () async {
            await go<void>(context, const SeatPage());
            await client.sitting.join(v.code); // the table learns the new face
            if (context.mounted) shut(context);
          },
        )
      else if (v.iHost) ...[
        R(
          'Make ${s.nickname} the host',
          icon: FontAwesomeIcons.crown,
          onTap: () => then(client.sitting.giveHost(v.sittingId, s.playerId)),
        ),
        R(
          'Ask ${s.nickname} to leave',
          icon: FontAwesomeIcons.doorOpen,
          sub: 'They cannot come back to this table',
          onTap: () => then(client.sitting.sendOut(v.sittingId, s.playerId)),
        ),
      ] else
        Mid(s.host ? 'Hosting tonight' : 'At the table', F.bd),
      if (s.turns > 0)
        Mid('${s.turns} turn${s.turns == 1 ? '' : 's'} so far', F.sm, w: 700),
      if (s.playerId != v.meId) ...[
        const Gap(1),
        R(
          'Never seat us together again',
          icon: FontAwesomeIcons.userSlash,
          sub: 'They are not told',
          onTap: () => then(client.safety.block(s.playerId)),
        ),
      ],
    ];
  },
);

class TotaPage extends StatelessWidget {
  const TotaPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    floor: 30,
    head: const Bar('AN EXTRA CHAIR'),
    children: [
      const Gap(6),
      Center(
        child: Art(24, 27, (p) => p.tota(12, 26, 10), label: 'Tota the parrot'),
      ),
      const Gap(2),
      const Mid('Invite Tota?', F.ti, slab: true),
      const Gap(3),
      const Line(FontAwesomeIcons.hand, 'Speaks only when someone taps him'),
      const Line(FontAwesomeIcons.chartPie, 'At most one turn in four'),
      const Line(FontAwesomeIcons.trophy, 'Never wins points'),
      const Line(FontAwesomeIcons.tag, 'His chits always carry a feather'),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('INVITE TOTA', () async {
          await client.sitting.rules(v.sittingId, v.rules.copyWith(tota: true));
          if (context.mounted) shut(context);
        }),
      ),
      Btn.bone('Only humans today', () => Navigator.of(context).pop()),
    ],
  );
}

/// Ties a television or laptop to the table.
class PairPage extends StatefulWidget {
  const PairPage(int this.sittingId, {super.key}) : hallId = null;
  const PairPage.hall(int this.hallId, {super.key}) : sittingId = null;
  final int? sittingId, hallId;
  @override
  State<PairPage> createState() => _PairPageState();
}

class _PairPageState extends State<PairPage> {
  final _code = TextEditingController();
  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('BIG SCREEN'),
    children: [
      Center(
        child: Art(46, 36, (p) {
          p
            ..box(0, 0, 46, 30, p.c.n900, r: 2.4)
            ..box(1.6, 1.6, 42.8, 26.8, brand.j600, r: 1)
            ..box(19, 30, 8, 3, p.c.n900)
            ..box(13, 33, 20, 1.4, p.c.n900)
            ..sunmark(14, 25, 18);
        }),
      ),
      const Gap(3),
      Line(
        FontAwesomeIcons.laptop,
        'Open ${joinLink('').replaceAll('/t/', '/screen')} on a laptop or TV',
      ),
      const Gap(1),
      const Sc('Type the code it shows'),
      Field(
        _code,
        max: 4,
        hint: 'K7PM',
        focus: true,
        caps: TextCapitalization.characters,
      ),
    ],
    foot: [
      Builder(
        builder: (context) => ListenableBuilder(
          listenable: _code,
          builder: (_, _) => Btn(
            'CONNECT',
            _code.text.trim().length != 4
                ? null
                : () async {
                    final hall = widget.hallId;
                    await (hall == null
                        ? client.screen.claim(_code.text, widget.sittingId!)
                        : client.screen.claimHall(_code.text, hall));
                    if (!context.mounted) return;
                    toast(context, 'Look up. It is on the big screen.');
                    shut(context);
                  },
          ),
        ),
      ),
    ],
  );
}

// ------------------------------------------------------------------ topic

class _TopicLands extends StatelessWidget {
  const _TopicLands(this.v);
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final t = v.topic!;
    final ready = v.seats.where((s) => s.ready).length;
    final foot = [
      Btn(
        v.me!.ready
            ? 'WAITING, $ready OF ${v.seats.length} READY'
            : t.serious
            ? 'WE ARE PRACTISING'
            : 'I AM READY',
        v.me!.ready ? null : () => client.sitting.ready(v.sittingId, true),
      ),
      if (t.serious && v.canSkip)
        Btn.bone('CHANGE THE TOPIC', () => client.topic.skip(v.sittingId)),
    ];
    final head = Clock(
      'THE TOPIC',
      v.secondsLeft(v.endsMs),
      (v.endsMs! - v.startedMs) / 1000,
      right: StopBtn(v),
    );
    if (t.serious) {
      return Page56(
        sky: Sky.gloomy,
        floor: 30,
        head: head,
        children: [
          TopicPan(t.text),
          const Gap(2),
          const Note(
            'Use an invented place and invented people. This is practice in thinking.',
          ),
          const Gap(1),
          const Note(
            'If this is happening now, close the app and call 112.',
            icon: FontAwesomeIcons.phone,
            color: tBad,
            ink: Colors.white,
          ),
        ],
        foot: foot,
      );
    }
    return Page56(
      sky: Sky.dawn,
      floor: 34,
      head: head,
      back: (p) => p
        ..rays(28, 54, 70)
        ..light(28, 12, 5),
      children: [
        const Gap(14),
        PopIn(child: TopicPan(t.text)),
        if (v.notice != null) ...[const Gap(2), Mid(v.notice!, F.sm)],
        const Gap(3),
        if (t.size == TopicSize.silly)
          Center(
            child: Art(
              46,
              18,
              (p) => p
                ..monkey(12, 17, 7)
                ..cat(34, 17, 7),
            ),
          )
        else
          Mid('Done means: ${t.done}', F.bd, w: 700),
        const Gap(3),
        Mid(switch (t.size) {
          TopicSize.silly => 'A Silly one. Take it seriously.',
          TopicSize.home => 'A Home one. Someone you love is in it.',
          TopicSize.campus => 'A Campus one. You could try it on Monday.',
          TopicSize.world => 'A World one. Look for who is missing.',
        }, F.bd),
      ],
      foot: foot,
    );
  }
}

/// Notes in private, before anyone speaks.
class ThinkPage extends StatefulWidget {
  const ThinkPage(this.v, {super.key});
  final TableView v;
  @override
  State<ThinkPage> createState() => _ThinkPageState();
}

class _ThinkPageState extends State<ThinkPage> {
  final _text = TextEditingController();
  ChitKind _kind = ChitKind.idea;
  bool _hatOn = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    if (v.myHat != null && !_hatOn) {
      return HatPage(v, () => setState(() => _hatOn = true));
    }
    final left = v.secondsLeft(v.endsMs);
    final head = Clock(
      'THINK ALONE',
      left,
      (v.endsMs! - v.startedMs) / 1000,
      right: StopBtn(v),
    );
    final notes = v.seats.fold(0, (n, s) => n + s.notes);
    if (v.me!.ready) {
      return Page56(
        sky: Sky.dawn,
        floor: 32,
        head: head,
        children: [
          Round(
            60,
            r: 14.5,
            seats: sitters(v.seats),
            onTap: (i) => chairSheet(context, v, v.seats[i]),
            badge: (i) => Plate('${v.seats[i].notes}', gold: true),
          ),
          Mid('$notes notes in ${v.seats.length} heads', F.md, slab: true),
          const Gap(1),
          const Mid('Numbers only. Words stay private.', F.sm, w: 700),
        ],
        foot: [
          Btn('TALKING STARTS IN ${left.ceil()}', null),
          Quiet(
            'One more thought',
            () => client.sitting.ready(v.sittingId, false),
          ),
        ],
      );
    }
    return Page56(
      sky: Sky.dawn,
      head: head,
      children: [
        Mid(v.topic!.text, F.sm),
        const Gap(2),
        Chips(kindNames, (k) => k == _kind, (k) => setState(() => _kind = k)),
        const Gap(2),
        Field(
          _text,
          max: 80,
          lines: 2,
          hint: 'What would you do?',
          counter: true,
        ),
        const Gap(2),
        for (final n in v.myNotes.reversed)
          R(n.text, icon: kindIcons[n.kind], sub: 'Your note, private'),
      ],
      foot: [
        Builder(
          builder: (context) => ListenableBuilder(
            listenable: _text,
            builder: (_, _) => Btn(
              'ADD NOTE',
              _text.text.trim().isEmpty
                  ? null
                  : () async {
                      await client.talk.saveNote(
                        v.sittingId,
                        _kind,
                        _text.text,
                      );
                      _text.clear();
                    },
            ),
          ),
        ),
        Quiet(
          'I am ready to talk',
          () => client.sitting.ready(v.sittingId, true),
        ),
      ],
    );
  }
}
