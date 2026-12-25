import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:golmez_client/golmez_client.dart';

import '../client.dart';
import '../kit/kit.dart';
import '../table/link.dart';
import 'arrive.dart';
import 'home.dart';
import 'table_page.dart';
import 'talk.dart';
import 'topics.dart';

final openTablesProvider = FutureProvider.autoDispose<List<SittingPeek>>(
  (ref) => client.open.tables(),
);

/// Tables with a free chair for anyone.
class OpenTablesPage extends ConsumerStatefulWidget {
  const OpenTablesPage({super.key});
  @override
  ConsumerState<OpenTablesPage> createState() => _OpenTablesPageState();
}

class _OpenTablesPageState extends ConsumerState<OpenTablesPage> {
  TopicSize? _size;
  @override
  Widget build(BuildContext context) {
    final all = ref.watch(openTablesProvider);
    final list = [
      for (final t in all.value ?? const <SittingPeek>[])
        if (_size == null || t.size == _size) t,
    ];
    final first = list.where((t) => !t.full).firstOrNull;
    void look(SittingPeek t) => go(context, MannersPage(t));
    return Page56(
      sky: Sky.dawn,
      head: Bar(
        'OPEN TABLES',
        right: RoundBtn(
          FontAwesomeIcons.arrowsRotate,
          'Look again',
          () => ref.invalidate(openTablesProvider),
        ),
      ),
      children: [
        Chips(
          {for (final s in TopicSize.values) s: sizeNames[s]!},
          (s) => s == _size,
          (s) => setState(() => _size = _size == s ? null : s),
        ),
        const Gap(3),
        if (all.hasError)
          Note(wordsFor(all.error!), icon: FontAwesomeIcons.moon)
        else if (list.isEmpty && !all.isLoading) ...[
          const Gap(10),
          const Mid('No open table right now', F.ti, slab: true),
          const Gap(2),
          const Mid(
            'Open one yourself: start a table and let anyone sit.',
            F.bd,
            w: 700,
          ),
        ],
        for (final t in list)
          R(
            t.topic ?? 'Still choosing a topic',
            icon: t.size == null
                ? FontAwesomeIcons.circleDot
                : sizeArt[t.size]!.$1,
            sub: [
              if (t.size != null) sizeNames[t.size]!,
              if (t.watching > 0) '${t.watching} listening',
              if (t.phase != Phase.lobby) 'already talking',
            ].join(', '),
            right: t.full ? 'Full' : '${8 - t.people.length} free',
            on: t == first,
            onTap: t.full ? null : () => look(t),
          ),
      ],
      foot: [
        Btn('SIT AT THE FIRST', first == null ? null : () => look(first)),
      ],
    );
  }
}

/// Agreed to every time, before sitting down with strangers.
class MannersPage extends StatelessWidget {
  const MannersPage(this.t, {super.key});
  final SittingPeek t;
  @override
  Widget build(BuildContext context) => Page56(
    sky: Sky.dawn,
    head: const Bar('HOUSE MANNERS'),
    children: [
      Round(
        46,
        r: 11,
        ring: 16,
        face: 3.6,
        seats: sitters(t.people),
      ),
      if (t.topic != null) ...[
        Mid(t.topic!, F.bd, slab: true),
        const Gap(3),
      ],
      const Line(
        FontAwesomeIcons.user,
        'Go hard on the idea, easy on the person',
      ),
      const Line(FontAwesomeIcons.lock, "Nobody's private details"),
      const Line(
        FontAwesomeIcons.flag,
        'One tap reports. A person reads it.',
      ),
    ],
    foot: [
      Builder(
        builder: (context) => Btn('I AGREE, SIT ME DOWN', () async {
          await client.open.sit(t.sittingId);
          if (context.mounted) sitAt(context, t.sittingId);
        }),
      ),
    ],
  );
}

/// Near the table without a chair of it: the waiting chair at an open table,
/// the audience at a hosted one.
class GuestPage extends StatelessWidget {
  const GuestPage(this.v, this.caption, {super.key});
  final TableView v;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final hosted = v.rules.hosted;
    final me = v.guests.firstWhere((g) => g.playerId == v.meId);
    final pouring =
        hosted &&
        v.phase == Phase.talk &&
        v.step == TalkStep.pouring &&
        v.turn?.playerId != v.meId &&
        v.myPour == null;
    if (pouring) return PourPage(v, caption, key: ValueKey(v.turn!.id));
    final speaking = v.phase == Phase.talk && v.step == TalkStep.speaking;
    final last = v.chits.lastOrNull;
    final (title, words) = switch (v.phase) {
      Phase.lobby => ('SOON', 'The host is setting the table.'),
      Phase.topic || Phase.think => ('THINKING', v.topic?.text ?? ''),
      Phase.talk when v.step == TalkStep.bell => (
        'THE TIME IS UP',
        'One more minute, or the plan? The table decides.',
      ),
      Phase.talk => (
        speaking ? v.nameOf(v.turn!.playerId).toUpperCase() : 'LISTENING',
        speaking
            ? caption == null || caption!.isEmpty
                  ? 'Listen for one thing to build on.'
                  : tailOf(caption!, 130)
            : last?.text ?? v.topic?.text ?? '',
      ),
      Phase.pick ||
      Phase.shape => ('CHOOSING', 'Which chits go into the plan?'),
      Phase.make => ('MAKING', 'They are putting the plan together.'),
      Phase.seal || Phase.judging => ('THE OWL', 'The plan is being judged.'),
      Phase.ownPour || Phase.result || Phase.closed => (
        'THE PLAN',
        v.verdict == null
            ? 'The plan is done.'
            : '${v.verdict!.score} out of 100. ${v.verdict!.line}',
      ),
    };
    final asks =
        hosted && v.phase.index <= Phase.talk.index && v.phase != Phase.lobby;
    return Page56(
      sky: Sky.sunny,
      floor: 32,
      head: v.endsMs == null || v.phase == Phase.judging
          ? Bar(title, left: const SizedBox(), right: StopBtn(v))
          : Clock(
              title,
              v.secondsLeft(v.endsMs),
              (v.endsMs! - v.startedMs) / 1000,
              right: StopBtn(v),
            ),
      children: [
        Round(
          hosted ? 40 : 46,
          r: 11,
          ring: 16,
          face: 3.8,
          seats: sitters(v.seats),
          talking: speaking ? v.turn!.playerId : null,
        ),
        if (hosted) ...[
          Center(
            child: Builder(
              builder: (context) => Wrap(
                spacing: 0.7 * context.u,
                children: [
                  for (final g in v.guests.take(7)) Face(g.person, 2.6),
                ],
              ),
            ),
          ),
          Mid('${v.guests.length} in the audience', F.cap, w: 700),
        ] else ...[
          Center(child: Art(16, 18, (p) => p.guy(me.person, 8, 17, 5))),
          const Center(child: Plate('YOU, LISTENING')),
          const Gap(2),
          const Mid('You can speak after this turn', F.bd),
        ],
        const Gap(2),
        if (words.isNotEmpty)
          Pan(
            pad: const EdgeInsets.all(3),
            child: Semantics(
              liveRegion: speaking,
              child: Tx(words, F.bd),
            ),
          ),
        if (me.why != null) ...[
          const Gap(2),
          const Note(
            'You asked for a chair. The host sees your line.',
            icon: FontAwesomeIcons.chair,
          ),
        ],
      ],
      foot: [
        if (hosted && v.phase == Phase.talk)
          Builder(
            builder: (context) => Btn(
              'SEND A CHIT',
              () => _line(
                context,
                'Send a chit',
                'One line for the table',
                'SEND',
                (s) => client.open.send(v.sittingId, s),
                'Sent. The host reads it first.',
              ),
            ),
          ),
        if (asks && me.why == null)
          Builder(
            builder: (context) => Btn.bone(
              'Ask for a chair',
              () => _line(
                context,
                'Why you?',
                "I read our hostel's water meter every week",
                'ASK FOR A CHAIR',
                (s) => client.open.askChair(v.sittingId, s),
                'Asked. Keep listening.',
              ),
            ),
          ),
      ],
    );
  }
}

Future<void> _line(
  BuildContext context,
  String title,
  String hint,
  String send,
  Future<void> Function(String) then,
  String done,
) => sheet(context, (_) => [_OneLine(title, hint, send, then, done)]);

class _OneLine extends StatefulWidget {
  const _OneLine(this.title, this.hint, this.send, this.then, this.done);
  final String title, hint, send, done;
  final Future<void> Function(String) then;
  @override
  State<_OneLine> createState() => _OneLineState();
}

class _OneLineState extends State<_OneLine> {
  final _text = TextEditingController();
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Mid(widget.title, F.ti, slab: true),
      const Gap(3),
      Field(_text, hint: widget.hint, lines: 2, focus: true, counter: true),
      const Gap(3),
      Btn(widget.send, () async {
        await widget.then(_text.text);
        if (!context.mounted) return;
        toast(context, widget.done);
        shut(context);
      }),
    ],
  );
}

/// The host of an audience: who speaks, who asks for a chair, what they sent.
class HostRoomPage extends ConsumerWidget {
  const HostRoomPage(this.id, {super.key, this.shown});
  final int id;
  final TableView? shown;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = shown ?? ref.watch(tableProvider(id)).view;
    if (v == null) return const SizedBox();
    final asking = [
      for (final g in v.guests)
        if (g.why != null) g,
    ];
    final speaker = v.step == TalkStep.speaking && v.phase == Phase.talk
        ? v.turn?.playerId
        : null;
    final first = asking.firstOrNull;
    return Page56(
      sky: Sky.sunny,
      head: const Bar('THE AUDIENCE'),
      children: [
        if (speaker != null)
          R(
            v.nameOf(speaker),
            face: v.seat(speaker)?.person ?? 1,
            sub: 'Speaking now. Tap to end the turn',
            right: 'End',
            on: true,
            onTap: () => client.open.hush(id, speaker),
          ),
        if (v.line.isNotEmpty)
          Sc('Waiting to speak', right: '${v.line.length}'),
        for (final (i, p) in v.line.indexed)
          if (p != 0)
            R(
              v.nameOf(p),
              face: v.seat(p)?.person ?? 1,
              sub: 'Tap to take them out of the line',
              right: i == 0 ? 'Next' : null,
              onTap: () => client.open.hush(id, p),
            ),
        Sc('Asking for a chair', right: '${asking.length}'),
        if (asking.isEmpty)
          Mid('${v.guests.length} in the audience', F.sm, w: 700),
        for (final g in asking)
          Builder(
            builder: (context) => R(
              g.nickname,
              face: g.person,
              sub: g.why,
              rightWidget: Ic(FontAwesomeIcons.plus, F.bd, color: h600),
              onTap: () => client.open.giveChair(id, g.playerId),
            ),
          ),
        if (v.sent.isNotEmpty)
          Sc('Chits from the audience', right: '${v.sent.length}'),
        for (final c in v.sent)
          Padding(
            padding: EdgeInsets.only(bottom: 1.5 * unitOf(context)),
            child: Pan(
              pad: const EdgeInsets.all(2.6),
              child: Builder(
                builder: (context) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Tx(c.text, F.bd),
                    Tx(c.nickname, F.cap, w: 700, color: context.slate),
                    const Gap(1.5),
                    Row(
                      spacing: 2 * context.u,
                      children: [
                        Expanded(
                          child: Btn.bone(
                            'No',
                            () => client.open.take(id, c.id, false),
                          ),
                        ),
                        Expanded(
                          child: Btn(
                            'TAKE IT',
                            () => client.open.take(id, c.id, true),
                            h: 8.4,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
      foot: [
        if (first != null)
          Btn(
            'GIVE ${first.nickname.toUpperCase()} A CHAIR',
            () => client.open.giveChair(id, first.playerId),
          ),
        if (first != null && v.seats.length >= 8)
          const Mid('Whoever has spoken most stands up.', F.cap, w: 700),
      ],
    );
  }
}
