import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import '../table/mic.dart';
import 'arrive.dart';
import 'kinds.dart';
import 'make.dart';
import 'open.dart';
import 'table_page.dart';

/// Around the table: ask, speak, pour, answer.
class TalkPage extends StatelessWidget {
  const TalkPage(this.v, this.caption, {super.key});
  final TableView v;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final mine = v.turn?.playerId == v.meId && v.meId != null;
    return switch (v.step) {
      TalkStep.speaking when mine => SpeakingPage(
        v,
        caption,
        key: ValueKey(v.turn!.id),
      ),
      TalkStep.pouring when mine && v.turn!.text == null && v.turn!.byHand =>
        NamePage(
          v,
          caption,
          key: ValueKey(v.turn!.id),
        ),
      TalkStep.pouring when mine || v.myPour != null => _Waiting(v),
      TalkStep.pouring => PourPage(v, caption, key: ValueKey(v.turn!.id)),
      TalkStep.answer => _Answer(v),
      TalkStep.bell => BellPage(v),
      _ => _Listening(v, caption),
    };
  }
}

/// The clock of this turn while someone speaks, else of the whole talk. What
/// is left of the whole talk always stands under it.
Widget talkClock(TableView v) {
  final turn = v.stepEndsMs != null && v.step != TalkStep.open;
  final name = switch (v.step) {
    TalkStep.open => 'THE FLOOR IS OPEN',
    TalkStep.speaking => v.nameOf(v.turn!.playerId).toUpperCase(),
    TalkStep.pouring => 'POURING',
    TalkStep.answer => 'POURED',
    TalkStep.bell => 'THE TIME IS UP',
  };
  final clock = Clock(
    v.turn?.byTota ?? false ? 'TOTA' : name,
    v.secondsLeft(turn ? v.stepEndsMs : v.endsMs),
    ((turn ? v.stepEndsMs! - v.stepStartedMs! : v.endsMs! - v.startedMs)) /
        1000,
    right: StopBtn(v),
    tota: v.turn?.byTota ?? false,
  );
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [clock, TalkLeft(v)],
  );
}

/// The time left in the whole talk, on every page of it.
class TalkLeft extends StatelessWidget {
  const TalkLeft(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final left = v.secondsLeft(v.endsMs), s = left.ceil();
    final time = '${s ~/ 60}:${'${s % 60}'.padLeft(2, '0')}';
    final words = v.step == TalkStep.bell
        ? 'More talk, or the plan?'
        : s > 0
        ? v.step == TalkStep.open
              ? '${v.enoughCount} of ${v.seats.length} have said enough'
              : s <= 30
              ? 'Last $time of the talk'
              : '$time of the talk left'
        : v.line.isNotEmpty
        ? 'Time is up. The line still speaks'
        : 'Time is up. This is the last turn';
    return Padding(
      padding: EdgeInsets.fromLTRB(
        12.4 * context.u,
        0,
        12.4 * context.u,
        1.2 * context.u,
      ),
      child: Row(
        spacing: 2 * context.u,
        children: [
          if (v.step != TalkStep.open && s > 0)
            Expanded(
              child: Meter(
                (left * 1000 / max(1, v.endsMs! - v.startedMs)).clamp(0, 1),
                h: 2,
                color: s <= 30 ? tBad : h400,
              ),
            ),
          Flexible(
            flex: 3,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Tx.al(words, F.sm, color: context.soft),
            ),
          ),
        ],
      ),
    );
  }
}

/// The talk is never cut off: the table is asked.
class BellPage extends StatelessWidget {
  const BellPage(this.v, {super.key});
  final TableView v;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunset,
    floor: 32,
    head: talkClock(v),
    children: [
      Round(
        46,
        r: 12.5,
        ring: 18,
        seats: sitters(v.seats),
        onTap: (i) => chairSheet(context, v, v.seats[i]),
        badge: (i) => v.seats[i].ready ? const Plate('ENOUGH') : null,
      ),
      const Mid('Has everyone said enough?', F.ti, slab: true),
      const Gap(3),
      Builder(
        builder: (context) => Row(
          spacing: 2 * context.u,
          children: [
            Expanded(
              child: Ballot(
                FontAwesomeIcons.clock,
                'Keep talking',
                'One more minute',
                votes: v.moreCount,
                mine: v.myMore == true,
                onTap: () => client.talk.more(v.sittingId),
              ),
            ),
            Expanded(
              child: Ballot(
                FontAwesomeIcons.diagramProject,
                'Make the plan',
                'I have said enough',
                votes: v.enoughCount,
                mine: v.myMore == false,
                onTap: () => client.sitting.ready(v.sittingId, true),
              ),
            ),
          ],
        ),
      ),
      const Gap(2),
      const Mid('Equal means one more minute.', F.sm, w: 700),
    ],
  );
}

class _Listening extends StatelessWidget {
  const _Listening(this.v, this.caption);
  final TableView v;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final id = v.sittingId;
    final waiting = v.line.contains(v.meId);

    final speaking = v.step == TalkStep.speaking;
    final recent = v.chits.length > 4
        ? v.chits.sublist(v.chits.length - 4)
        : v.chits;
    final small = waiting || v.rules.kind == TableKind.silent;
    const spots = [
      (-4.0, -4.0, 12.0),
      (5.0, -2.0, -10.0),
      (-1.0, 5.0, 4.0),
      (6.0, 6.0, 8.0),
    ];
    return Page56(
      sky: Sky.sunny,
      floor: 32,
      head: talkClock(v),
      children: [
        Round(
          small ? 38 : 48,
          r: small ? 10 : 13.5,
          ring: small ? 14.4 : 19.4,
          face: small ? 3.6 : 4.3,
          seats: sitters(v.seats),
          talking: speaking ? v.turn!.playerId : null,
          onTap: (i) => chairSheet(context, v, v.seats[i]),
          on: [
            for (final (i, _) in recent.indexed)
              (p, e) => p.chit3(
                e,
                spots[i].$1 * (small ? 0.7 : 1),
                spots[i].$2 * (small ? 0.7 : 1),
                7,
                [h100, c050, h200, p.c.j100][i],
                -spots[i].$3,
              ),
          ],
        ),
        if (speaking)
          Pan(
            pad: const EdgeInsets.all(3),
            child: Semantics(
              liveRegion: true,
              child: Tx(
                caption == null || caption!.isEmpty || !Ease.captions
                    ? '${v.nameOf(v.turn!.playerId)} is speaking. Listen for one thing to build on.'
                    : tailOf(caption!, 130),
                F.bd,
              ),
            ),
          )
        else
          Mid(
            v.chits.isEmpty ? 'Who goes first?' : 'Who has something to add?',
            F.md,
            slab: true,
          ),
        if (v.myHat case final hat?) ...[
          const Gap(2),
          Note(
            'You are ${hat.who[0].toLowerCase()}${hat.who.substring(1)}. '
            '${hat.wish}',
            icon: FontAwesomeIcons.hatWizard,
          ),
        ],
        if (waiting) ...[
          Sc(
            switch (v.line.indexOf(v.meId!)) {
              0 => 'You are next',
              1 => 'You are 2nd in line',
              2 => 'You are 3rd in line',
              final i => 'You are ${i + 1}th in line',
            },
            right: 'fewest turns, then most asked',
          ),
          for (final (i, p) in v.line.take(3).indexed)
            R(
              p == 0 ? 'Tota' : v.nameOf(p),
              face: p == 0 ? null : v.seat(p)?.person ?? 1,
              icon: p == 0 ? FontAwesomeIcons.feather : null,
              onTap: v.seat(p) == null
                  ? null
                  : () => chairSheet(context, v, v.seat(p)!),
              sub: p == 0
                  ? 'AI seat'
                  : '${_times(v.seat(p)?.turns ?? 0, 'turn')}, asked '
                        '${_times(v.asked[i], 'time')}',
              right: const ['Next', '2nd', '3rd'][i],
            ),
          if (v.myNotes.isNotEmpty) ...[
            const Sc('What will you say?'),
            _NotePick(v),
          ],
        ] else ...[
          if (v.chits.isNotEmpty)
            const Sc('On the table', right: 'tap to build on one'),
          for (final c in v.chits.reversed)
            ChitRow(c, v.by(c), onTap: () => chitSheet(context, v, c)),
        ],
        if (v.iHost && v.guests.isNotEmpty)
          Builder(
            builder: (context) => R(
              'The audience',
              icon: FontAwesomeIcons.users,
              sub:
                  '${v.guests.length} here, '
                  '${v.guests.where((g) => g.why != null).length} asking, '
                  '${v.sent.length} chits',
              on: v.sent.isNotEmpty,
              rightWidget: const SizedBox(),
              onTap: () => go(context, HostRoomPage(id)),
            ),
          ),
        if (v.rules.tota && !waiting)
          Builder(
            builder: (context) => R(
              'Ask Tota',
              icon: FontAwesomeIcons.feather,
              sub: 'Our guest, when you want him',
              onTap: () => totaSheet(context, v),
            ),
          ),
      ],
      foot: [
        if (waiting) ...[
          // Once in each turn of somebody else: it moves you up the line.
          Btn(
            v.mayPress ? 'I STILL WANT TO SPEAK' : 'YOU ARE IN THE LINE',
            v.mayPress ? () => client.talk.askToSpeak(id, null, null) : null,
          ),
          Quiet('Step out of the line', () => client.talk.stepOut(id)),
        ] else if (v.rules.kind == TableKind.silent)
          SilentLine(v)
        else ...[
          if (Ease.type && v.rules.allowTyped)
            Builder(
              builder: (context) =>
                  Btn('TYPE MY TURN', () => typeSheet(context, v)),
            )
          else
            Btn(
              'I WANT TO SPEAK',
              () => client.talk.askToSpeak(id, null, null),
            ),
          if (Ease.type && v.rules.allowTyped)
            Btn.bone(
              'I will speak this time',
              () => client.talk.askToSpeak(id, null, null),
            )
          else if (v.rules.allowTyped)
            Builder(
              builder: (context) =>
                  Btn.bone('I would rather type', () => typeSheet(context, v)),
            ),
        ],
        // The talk ends early only when everybody says so.
        if (!waiting && v.step == TalkStep.open)
          Quiet(
            v.me!.ready ? 'Wait, I have more to say' : 'I have said enough',
            () => client.sitting.ready(id, !v.me!.ready),
          ),
      ],
    );
  }
}

String _times(int n, String what) => n == 1 ? '1 $what' : '$n ${what}s';

/// The author's own words in place of the scribe's, before or after pouring.
Future<void> wordsSheet(BuildContext context, TableView v, [ChitView? chit]) {
  final turn = v.turn;
  return sheet(
    context,
    (context) => [
      const Mid('Say it your way', F.ti, slab: true),
      const Gap(3),
      LineEdit(
        start: chit?.text ?? turn?.text ?? '',
        max: 80,
        hint: 'The one thing you want them to keep',
        save: 'PUT IT ON THE TABLE',
        onSave: (text) {
          // It may have become a chit while I was writing.
          final now = ProviderScope.containerOf(
            context,
            listen: false,
          ).read(tableProvider(v.sittingId)).view;
          final id =
              chit?.id ??
              (now?.step == TalkStep.pouring && now?.turn?.id == turn?.id
                  ? null
                  : now?.chits
                        .where((c) => c.authorId == v.meId)
                        .lastOrNull
                        ?.id);
          return id == null
              ? client.talk.nameChit(
                  v.sittingId,
                  turn!.id,
                  turn.kind ?? ChitKind.idea,
                  text,
                )
              : client.talk.renameChit(v.sittingId, id, text);
        },
      ),
    ],
  );
}

String tailOf(String s, int n) {
  if (s.length <= n) return s;
  final cut = s.substring(s.length - n);
  return '…${cut.substring(cut.indexOf(' ') + 1)}';
}

class _NotePick extends StatefulWidget {
  const _NotePick(this.v);
  final TableView v;
  @override
  State<_NotePick> createState() => _NotePickState();
}

class _NotePickState extends State<_NotePick> {
  int? _at;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final n in widget.v.myNotes)
        R(
          n.text,
          icon: kindIcons[n.kind],
          sub: 'Your note',
          on: _at == n.id,
          onTap: () async {
            await client.talk.askToSpeak(widget.v.sittingId, null, n.id);
            if (mounted) setState(() => _at = n.id);
          },
        ),
    ],
  );
}

Future<void> chitSheet(BuildContext context, TableView v, ChitView c) =>
    sheet(context, (context) {
      final grew = v.chits.where((x) => x.buildOnId == c.id);
      final from = v.chit(c.buildOnId);
      return [
        ChitRow(c, '${v.by(c)}, ${kindNames[c.kind]!.toLowerCase()}'),
        if (c.authorId == v.meId && v.debate == null)
          Quiet('Change the words', () => wordsSheet(context, v, c)),
        if (v.iHost && (v.rules.open || v.rules.hosted))
          Quiet('Take this chit off the table', () async {
            await client.open.removeChit(v.sittingId, c.id);
            if (context.mounted) shut(context);
          }),
        if (c.words != null && c.words != c.text) ...[
          const Gap(1),
          Note('“${c.words}”', icon: FontAwesomeIcons.quoteLeft),
        ],
        if (from != null) ...[const Sc('Built on'), ChitRow(from, v.by(from))],
        if (grew.isNotEmpty) const Sc('Grew into'),
        for (final g in grew) ChitRow(g, v.by(g)),
        const Gap(2),
        Row(
          spacing: 2 * context.u,
          children: [
            Expanded(
              child: Btn.bone('REPORT', () => _to(context, ReportPage(v))),
            ),
            Expanded(
              child: Btn(
                'BUILD ON IT',
                () => _to(context, BuildPage(v, c)),
                h: 8.4,
              ),
            ),
          ],
        ),
      ];
    });

Future<void> _to(BuildContext context, Widget page) =>
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => Scaffold(body: page)),
    );

class BuildPage extends StatefulWidget {
  const BuildPage(this.v, this.c, {super.key});
  final TableView v;
  final ChitView c;
  @override
  State<BuildPage> createState() => _BuildPageState();
}

class _BuildPageState extends State<BuildPage> {
  int _at = 0;
  static const _how = [
    ('Make it better', FontAwesomeIcons.plus),
    ('Point out a problem', FontAwesomeIcons.triangleExclamation),
    ('Mix it with another chit', FontAwesomeIcons.shuffle),
  ];
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunny,
    head: const Bar('BUILD ON IT'),
    children: [
      const Gap(3),
      Center(child: Chit(widget.c.text)),
      const Gap(5),
      const Sc('I want to'),
      for (final (i, (name, icon)) in _how.indexed)
        R(name, icon: icon, on: i == _at, onTap: () => setState(() => _at = i)),
    ],
    foot: [
      if (widget.v.rules.kind != TableKind.silent)
        Builder(
          builder: (context) => Btn('JOIN THE LINE', () async {
            await client.talk.askToSpeak(widget.v.sittingId, widget.c.id, null);
            if (context.mounted) shut(context);
          }),
        ),
      if (widget.v.rules.allowTyped || widget.v.rules.kind == TableKind.silent)
        Builder(
          builder: (context) => Btn.bone('Type it', () async {
            await typeSheet(context, widget.v, on: widget.c);
            if (context.mounted) shut(context);
          }),
        ),
    ],
  );
}

/// A typed turn waits in the same line and earns the same points.
Future<void> typeSheet(BuildContext context, TableView v, {ChitView? on}) =>
    sheet(context, (context) => [_Typing(v, on)]);

class _Typing extends StatefulWidget {
  const _Typing(this.v, this.on);
  final TableView v;
  final ChitView? on;
  @override
  State<_Typing> createState() => _TypingState();
}

class _TypingState extends State<_Typing> {
  /// Words not sent yet outlive the sheet, for when it is closed by mistake or
  /// by the table moving on.
  static (int, String) _draft = (0, '');
  late final _text = TextEditingController(
    text: _draft.$1 == widget.v.sittingId ? _draft.$2 : '',
  );
  ChitKind _kind = ChitKind.idea;
  @override
  void dispose() {
    _draft = (widget.v.sittingId, _text.text);
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Consumer(
        builder: (context, ref, _) => Ticking((context) {
          final v = ref.read(tableProvider(widget.v.sittingId)).view;
          return v?.step == TalkStep.bell && v?.phase == Phase.talk
              ? Note(
                  'The time is up. Send it in '
                  '${v!.secondsLeft(v.stepEndsMs).ceil()} and it still counts.',
                  icon: FontAwesomeIcons.clock,
                )
              : const SizedBox();
        }),
      ),
      Mid(
        widget.on == null ? 'Type your turn' : 'Build on “${widget.on!.text}”',
        F.md,
        slab: true,
      ),
      const Gap(3),
      Chips(kindNames, (k) => k == _kind, (k) => setState(() => _kind = k)),
      const Gap(2),
      Field(
        _text,
        max: 240,
        lines: 3,
        hint: 'What if the monkey is lonely?',
        focus: true,
        counter: true,
      ),
      const Gap(2),
      ListenableBuilder(
        listenable: _text,
        builder: (context, _) => Btn(
          'READ IT OUT',
          _text.text.trim().isEmpty
              ? null
              : () async {
                  await client.talk.type(
                    widget.v.sittingId,
                    _kind,
                    _text.text,
                    widget.on?.id,
                  );
                  _text.clear();
                  if (context.mounted) shut(context);
                },
        ),
      ),
    ],
  );
}

Future<void> totaSheet(BuildContext context, TableView v) => sheet(
  context,
  (context) => [
    const Mid('Ask Tota for', F.ti, slab: true),
    const Gap(3),
    for (final (key, name, icon) in const [
      ('question', 'A question we missed', FontAwesomeIcons.question),
      ('variable', 'A variable we forgot', FontAwesomeIcons.sliders),
      ('strange', 'A strange idea', FontAwesomeIcons.shuffle),
      ('recap', 'What we have said so far', FontAwesomeIcons.list),
    ])
      R(
        name,
        icon: icon,
        onTap: () async {
          await client.talk.askTota(v.sittingId, key);
          if (context.mounted) shut(context);
        },
      ),
  ],
);

// ------------------------------------------------------------------ my turn

class SpeakingPage extends StatefulWidget {
  const SpeakingPage(
    this.v,
    this.caption, {
    super.key,
    this.clock,
    this.extra = const [],
    this.typed = false,
  });
  final TableView v;
  final String? caption;

  /// A debate has its own clock, shows the rival's last words and lets a
  /// speaker without a microphone write.
  final Widget? clock;
  final List<Widget> extra;
  final bool typed;
  @override
  State<SpeakingPage> createState() => _SpeakingPageState();
}

class _SpeakingPageState extends State<SpeakingPage> {
  final _mic = Mic();
  String? _trouble;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  /// Captions are a help and never a condition: without them the turn goes on.
  Future<void> _listen() async {
    const no = 'No captions this time. Speak anyway, the table hears you.';
    try {
      final sound = await _mic.open();
      if (sound == null) {
        if (mounted) {
          setState(
            () => _trouble =
                'The microphone is not allowed. Speak anyway, and name your chit after.',
          );
        }
        return;
      }
      if (!mounted) return;
      final ok = await client.voice.speak(
        widget.v.sittingId,
        widget.v.turn!.id,
        sound,
      );
      if (!ok && mounted) setState(() => _trouble = no);
    } catch (_) {
      if (mounted) setState(() => _trouble = no);
    }
  }

  @override
  void dispose() {
    _mic.stop().whenComplete(_mic.dispose);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    final left = v.secondsLeft(v.stepEndsMs);
    final person = v.me!.person;
    final done = Btn.bone('I AM DONE', () => client.talk.done(v.sittingId));
    if (left <= 5) {
      return Page56(
        sky: Sky.gloomy,
        children: [
          const Gap(14),
          PopIn(key: ValueKey(left.ceil()), child: Shout('${left.ceil()}', 70)),
          Center(
            child: Art(24, 22, (p) => p.guy(person, 12, 21, 6.4, talk: true)),
          ),
          const Gap(3),
          const Mid('Finish the thought', F.md, slab: true),
        ],
        foot: [done],
      );
    }
    final foot = [
      done,
      if (widget.typed)
        Builder(
          builder: (context) =>
              Quiet('I would rather type', () => typeSheet(context, v)),
        ),
    ];
    final on = v.chit(v.turn!.buildOnId);
    return Page56(
      sky: Sky.sunny,
      floor: 40,
      back: (p) => p
        ..light(28, 16, 6)
        ..rays(28, 48, 50),
      head: widget.clock ?? talkClock(v),
      children: [
        const Gap(8),
        Center(
          child: Loop(
            const Duration(milliseconds: 600),
            (_, t) => Art(
              30,
              32,
              (p) =>
                  p.guy(person, 15, 31, 9.4, pose: Pose.speak, talk: t < 0.5),
            ),
          ),
        ),
        const Gap(2),
        ValueListenableBuilder(
          valueListenable: _mic.level,
          builder: (_, level, _) => Center(
            child: Art(36, 10, (p) {
              for (var i = 0; i < 30; i++) {
                final h =
                    0.5 +
                    4 *
                        level *
                        (0.35 +
                            0.65 * (sin(i * 47 + 20.0) * cos(i * 23.0)).abs());
                p.box(i * 1.15 + 0.7, 5 - h, 0.62, 2 * h, p.c.s400, r: 0.28);
              }
            }),
          ),
        ),
        const Gap(1),
        if (on != null)
          Note('Building on: ${on.text}', icon: FontAwesomeIcons.link),
        if (_trouble != null)
          Note(_trouble!, icon: FontAwesomeIcons.microphoneSlash)
        else if (widget.caption?.isNotEmpty ?? false)
          Pan(
            pad: const EdgeInsets.all(3),
            child: Tx(tailOf(widget.caption!, 110), F.bd),
          )
        else
          const Note(
            'Speak now. Your words appear here.',
            icon: FontAwesomeIcons.microphone,
          ),
        ...widget.extra,
      ],
      foot: foot,
    );
  }
}

class NamePage extends StatefulWidget {
  const NamePage(this.v, this.caption, {super.key});
  final TableView v;
  final String? caption;
  @override
  State<NamePage> createState() => _NamePageState();
}

class _NamePageState extends State<NamePage> {
  final _text = TextEditingController();
  late ChitKind _kind = widget.v.turn!.kind ?? ChitKind.idea;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.sunny,
    head: Bar(
      'NAME YOUR CHIT',
      left: const SizedBox(),
      right: StopBtn(widget.v),
    ),
    children: [
      const Sc('In one line', right: 'I could not catch it'),
      Field(
        _text,
        max: 80,
        lines: 2,
        focus: true,
        counter: true,
        hint: 'The one thing you want them to keep',
      ),
      const Sc('It is'),
      Chips(kindNames, (k) => k == _kind, (k) => setState(() => _kind = k)),
      if (widget.caption?.isNotEmpty ?? false) ...[
        const Sc('What we heard', right: 'tap to use'),
        Pan(
          color: c100,
          pad: const EdgeInsets.all(3),
          onTap: () {
            final w = widget.caption!.trim();
            _text.text = w.length > 80 ? w.substring(0, 80) : w;
          },
          child: Tx('“${tailOf(widget.caption!, 200)}”', F.sm, w: 700),
        ),
      ],
      const Gap(2),
      Mid(
        '${widget.v.pourCount} of ${widget.v.pourNeed} have poured',
        F.sm,
        w: 700,
      ),
    ],
    foot: [
      ListenableBuilder(
        listenable: _text,
        builder: (_, _) => Btn(
          'PUT IT ON THE TABLE',
          _text.text.trim().isEmpty
              ? null
              : () => client.talk.nameChit(
                  widget.v.sittingId,
                  widget.v.turn!.id,
                  _kind,
                  _text.text,
                ),
        ),
      ),
    ],
  );
}

// ------------------------------------------------------------------ pouring

class PourPage extends StatefulWidget {
  const PourPage(this.v, this.caption, {super.key});
  final TableView v;
  final String? caption;
  @override
  State<PourPage> createState() => _PourPageState();
}

class _PourPageState extends State<PourPage> {
  int? _value;
  @override
  Widget build(BuildContext context) {
    final v = widget.v, t = v.turn!;
    final who = t.byTota ? 'Tota' : v.nameOf(t.playerId);
    final words = t.text ?? t.words ?? widget.caption;
    Future<void> pour(int n) => client.talk.pour(v.sittingId, t.id, n);
    return Page56(
      sky: Sky.sunny,
      floor: 30,
      head: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Clock(
            'POUR FOR ${who.toUpperCase()}',
            v.secondsLeft(v.stepEndsMs),
            (v.stepEndsMs! - v.stepStartedMs!) / 1000,
            right: StopBtn(v),
          ),
          if (v.debate == null) TalkLeft(v),
        ],
      ),
      children: [
        const Gap(6),
        Center(
          child: Art(
            26,
            24,
            (p) => t.byTota
                ? p.tota(13, 23, 9)
                : p.guy(v.seat(t.playerId)?.person ?? 1, 13, 23, 6.6),
          ),
        ),
        Center(
          child: Chit(
            words == null || words.isEmpty
                ? 'What $who just said'
                : tailOf(words, 110),
          ),
        ),
        const Gap(4),
        const Mid('How warm is this idea?', F.bd, slab: true),
        const Gap(2),
        Five(_value, (n) => setState(() => _value = n)),
        const Gap(1),
        const Mid('Nobody ever sees who poured what.', F.cap, w: 700),
      ],
      foot: [
        Btn('POUR', _value == null ? null : () => pour(_value!)),
        Quiet('I cannot say', () => pour(0)),
      ],
    );
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting(this.v);
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final others = v.pourNeed, t = v.turn!;
    final mine = t.playerId == v.meId;
    return Page56(
      sky: Sky.sunny,
      floor: 32,
      head: talkClock(v),
      children: [
        Round(
          mine ? 52 : 60,
          r: 14.5,
          seats: sitters(v.seats),
          onTap: (i) => chairSheet(context, v, v.seats[i]),
          on: [
            for (var i = 0; i < others; i++)
              if (Pen.chair(0, 0, 9, i, others) case final o)
                chaiOn(o.dx, o.dy, 2.4, i < v.pourCount ? 4 : 0),
          ],
        ),
        Mid('${v.pourCount} of $others have poured', F.ti, slab: true),
        const Gap(1.5),
        if (mine && t.text != null) ...[
          const Gap(1.5),
          Center(
            child: PopIn(
              key: ValueKey(t.text),
              child: Chit(
                t.text!,
                w: 46,
                onTap: () => wordsSheet(context, v),
              ),
            ),
          ),
        ] else
          Mid(
            t.text != null
                ? 'Someone is still thinking'
                : mine
                ? 'Your words are becoming a chit'
                : 'The chit is being written',
            F.sm,
            w: 700,
          ),
      ],
      foot: [
        if (mine)
          Builder(
            builder: (context) => Btn.bone(
              t.text == null ? 'I will write it myself' : 'Change the words',
              () => wordsSheet(context, v),
            ),
          ),
      ],
    );
  }
}

class _Answer extends StatelessWidget {
  const _Answer(this.v);
  final TableView v;
  @override
  Widget build(BuildContext context) {
    final c = v.chit(v.turn?.chitId);
    if (c == null) return _Listening(v, null);
    final warm = c.warmth ?? 50;
    final hottest =
        v.chits.every((x) => (x.warmth ?? 0) <= warm) && v.chits.length > 1;
    final next = v.line.firstOrNull;
    return Page56(
      sky: Sky.sunny,
      floor: 30,
      head: talkClock(v),
      back: (p) => p.rays(28, 46, 60),
      children: [
        const Gap(2),
        Center(
          child: TweenAnimationBuilder(
            tween: Tween(begin: 0.0, end: warm / 20),
            duration: Duration(milliseconds: context.calm ? 0 : 1400),
            curve: Curves.easeOut,
            builder: (_, level, _) =>
                Art(30, 42, (p) => p.chai(15, 40, 15, level)),
          ),
        ),
        PopIn(child: Shout('$warm', 30)),
        const Gap(3),
        Center(child: Chit(c.text, w: 44, h: 11)),
        const Gap(3),
        Mid(
          c.byTota
              ? "Tota's chits can be used. The points go to nobody."
              : hottest
              ? 'Hottest chit so far'
              : c.pours == 1
              ? 'One person poured'
              : '${c.pours} people poured',
          F.sm,
          w: 700,
        ),
      ],
      foot: [
        Btn(
          next == null
              ? 'THE FLOOR IS OPEN'
              : 'NEXT: ${next == 0 ? 'TOTA' : v.nameOf(next).toUpperCase()}',
          null,
        ),
        if (c.authorId != null && c.authorId == v.meId)
          Builder(
            builder: (context) =>
                Quiet('Change the words', () => wordsSheet(context, v, c)),
          ),
      ],
    );
  }
}
