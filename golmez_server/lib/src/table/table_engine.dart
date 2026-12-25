import 'dart:math';

import '../generated/protocol.dart';
import '../plan/to_text.dart';
import '../score/score.dart';
import 'kinds.dart';
import 'recipes.dart';
import 'topics.dart';

const maxSeats = 8;
const _chairHeldMs = 60000;

/// When the table would be left with one person, it waits longer for the rest.
const _tableHeldMs = 180000;

/// A line that falls for a moment is not somebody leaving.
const _blinkMs = 5000;
const _bellMs = 15000;
const _minuteMs = 60000;

/// Every page after the topic opens with a sign that says what happens now.
const _signMs = 2500;

/// After everybody has voted there is a moment to change one's mind.
const _settleMs = 3000;
const _chairsMoveMs = 600000;

const _answerMs = 4000;
const _namingGraceMs = 12000;
const _lastWordsMs = 1200;
const _leaseMs = 5000;
const _owlSleepsMs = 30000;
const _owlLeastMs = 7000; // time for the knock and the walk to the table
const _ownPourMs = 12000;

/// What the owl is allowed to know. No names, no warmth, no talk.
typedef JudgeCase = ({
  TopicCard topic,
  PlanShape? shape,
  List<PlanPiece> pieces,
  bool agreedByAll,
});

/// One sitting. The server owns the clock and is the only writer; every public
/// method is something a person asked for and is refused if the moment is wrong.
class TableEngine {
  TableEngine(
    this.s, {
    required this.now,
    required this.judge,
    this.judgeDebate,
    this.scribe,
    this.onChange,
    this.onPlan,
    Random? random,
  }) : _random = random ?? Random.secure();

  final TableState s;
  final int Function() now;
  final Future<Verdict> Function(JudgeCase) judge;

  /// Marks for both sides of a debate, and one remark.
  final Future<(int, int, String)> Function(TopicCard, Debate)? judgeDebate;

  /// Makes one short line out of what somebody said. Null when it said nothing.
  final Future<(ChitKind, String)?> Function(String topic, String words)?
  scribe;

  /// Called after every change, with [TableState.seq] already raised.
  final void Function()? onChange;

  /// Called when the plan is final, and again if a late verdict arrives.
  final void Function()? onPlan;

  final Random _random;
  final _undo = <int, List<({PlanPiece? before, int id, int version})>>{};
  bool _judging = false;
  Verdict? _verdict;

  static TableState fresh({
    required int sittingId,
    required String code,
    required int hostId,
    required Rules rules,
    required int now,
  }) => TableState(
    sittingId: sittingId,
    code: code,
    rules: rules,
    hostId: hostId,
    seats: [],
    phase: Phase.lobby,
    step: TalkStep.open,
    startedMs: now,
    proposals: [],
    line: [],

    pours: [],
    chits: [],
    pieces: [],
    holds: [],
    points: [],
    blocked: [],
  );

  // ------------------------------------------------------------- helpers

  Recipe get recipe => Recipe.of(s.rules.pace);
  Iterable<SeatState> get _here => s.seats.where((x) => !x.left);
  Iterable<SeatState> get _active => _here.where(
    (x) => x.online || (x.awayMs != null && now() - x.awayMs! < _blinkMs),
  );

  SeatState? seatOf(int? playerId) =>
      _here.where((x) => x.playerId == playerId).firstOrNull;

  SeatState _seat(int playerId) =>
      seatOf(playerId) ?? _no('no_seat', 'You have no chair at this table.');

  Never _no(String code, [String message = 'Not now.', List<String>? more]) =>
      throw TableException(code: code, message: message, suggestions: more);

  void _in(Set<Phase> phases) {
    if (!phases.contains(s.phase) || s.pausedMs != null) _no('wrong_phase');
  }

  void _host(int me) {
    _seat(me);
    if (s.hostId != me) _no('host_only', 'Only the host can do that.');
  }

  int _id() => s.nextId++;

  void _changed() {
    s.seq++;
    onChange?.call();
  }

  String _name(int? id) =>
      s.seats.where((x) => x.playerId == id).firstOrNull?.nickname ?? 'Someone';

  // ------------------------------------------------------------ audience

  Guest? _guest(int? id) =>
      s.guests?.where((g) => g.playerId == id).firstOrNull;

  bool isHere(int? id) => seatOf(id) != null || _guest(id) != null;

  /// Everyone at or near the table.
  Iterable<int> get people => [
    for (final x in _here) x.playerId,
    for (final g in s.guests ?? const <Guest>[]) g.playerId,
  ];

  /// Somebody without a chair: they listen, and at a hosted table they pour.
  void _listen(Player p) {
    final all = s.guests ??= [];
    if (all.length >= (s.rules.hosted ? 100 : 4)) {
      _no('table_full', 'There is no room to stand either.');
    }
    if (!s.rules.hosted && s.phase.index > Phase.talk.index) {
      _no('wrong_phase', 'They are making their plan now.');
    }
    // One whole turn first: the running one, or the next.
    final running = s.phase == Phase.talk && s.step != TalkStep.open;
    all.add(
      Guest(
        playerId: p.id!,
        nickname: p.nickname,
        person: p.person,
        turnAt: s.turnCount + (running ? 0 : 1),
      ),
    );
    _changed();
  }

  /// The waiting chair becomes a real one after a turn has been heard.
  bool _seatListeners() {
    if (!s.rules.open || s.rules.hosted || s.guests == null) return false;
    var any = false;
    for (final g in [...s.guests!]) {
      final heard =
          s.phase.index > Phase.talk.index ||
          (s.phase == Phase.talk &&
              s.step == TalkStep.open &&
              s.turnCount >= g.turnAt);
      if (!heard || _here.length >= maxSeats) continue;
      _toChair(g);
      any = true;
    }
    return any;
  }

  void _toChair(Guest g) {
    s.guests!.remove(g);
    final old = s.seats.where((x) => x.playerId == g.playerId).firstOrNull;
    if (old != null) {
      old
        ..left = false
        ..online = g.online
        ..awayMs = g.awayMs;
      return;
    }
    s.seats.add(
      SeatState(
        playerId: g.playerId,
        nickname: g.nickname,
        person: g.person,
        joinedMs: now(),
        late: s.phase != Phase.lobby,
        online: g.online,
        awayMs: g.awayMs,
        notes: [],
      ),
    );
  }

  Guest _audience1(int me) {
    final g = _guest(me);
    if (g == null || !s.rules.hosted) _no('wrong_phase');
    return g;
  }

  void askChair(int me, String why) {
    final g = _audience1(me);
    if (s.phase.index > Phase.talk.index) _no('wrong_phase');
    g.why = _line(why, 80);
    _changed();
  }

  /// One chit from the audience. It waits until the host takes it.
  void send(int me, String text) {
    final g = _audience1(me);
    _in({Phase.talk});
    final all = s.sent ??= [];
    if (all.any((c) => c.playerId == me)) {
      _no('limit_reached', 'The host is still reading your last one.');
    }
    if (all.length >= 30) _no('limit_reached', 'The host has a full tray.');
    all.add(
      SentChit(
        id: _id(),
        playerId: me,
        nickname: g.nickname,
        text: _line(text, 80),
      ),
    );
    _changed();
  }

  void take(int me, int id, bool yes) {
    _host(me);
    final c = s.sent?.where((c) => c.id == id).firstOrNull;
    if (c == null) return; // taken already
    s.sent!.remove(c);
    if (yes) {
      _in({Phase.talk});
      s.chits.add(
        ChitView(
          id: _id(),
          authorId: c.playerId,
          kind: ChitKind.idea,
          text: c.text,
          typed: true,
        ),
      );
    }
    _changed();
  }

  /// With an audience the chairs also move by themselves: every ten minutes
  /// whoever has waited longest sits down.
  bool _rotate(int t) {
    if (!s.rules.hosted || s.phase != Phase.talk || s.step != TalkStep.open) {
      return false;
    }
    final since = s.chairMs ??= t;
    final next = s.guests?.where((g) => g.why != null && g.online).firstOrNull;
    if (next == null || t - since < _chairsMoveMs) return false;
    giveChair(s.hostId, next.playerId);
    return true;
  }

  /// Relay: this table's half made plan, for the next one to finish.
  ({PlanShape? shape, List<PlanPiece> pieces}) handOver() {
    _in({Phase.make});
    return (shape: s.shape, pieces: [for (final p in s.pieces) p.copyWith()]);
  }

  void takeOver(({PlanShape? shape, List<PlanPiece> pieces}) half) {
    _in({Phase.make});
    s
      ..shape = half.shape
      // Their chits stay with them, so nobody here earns points for those.
      ..pieces = [for (final p in half.pieces) p.copyWith(chitId: null)]
      ..planId = half.pieces.fold<int>(s.nextId, (m, p) => max(m, p.id + 1))
      ..nextId = s.planId! + 1
      ..holds = []
      ..notice = "This is another table's plan. Finish it for them.";
    for (final x in s.seats) {
      x.ready = false;
    }
    _undo.clear();
    _changed();
  }

  /// Somebody from the audience sits down. At a full table whoever has spoken
  /// most stands up for them.
  void giveChair(int me, int other) {
    _host(me);
    final g = _guest(other);
    if (g == null || !s.rules.hosted) _no('wrong_phase');
    _in({Phase.lobby, Phase.topic, Phase.think, Phase.talk});
    if (_here.length >= maxSeats) {
      final up = _here
          .where((x) => x.playerId != s.hostId)
          .where(
            (x) => x.playerId != s.turn?.playerId || s.step == TalkStep.open,
          )
          .reduce((a, b) => b.turns > a.turns ? b : a);
      _drop(up);
      s.guests!.add(
        Guest(
          playerId: up.playerId,
          nickname: up.nickname,
          person: up.person,
          turnAt: 0,
          online: true,
        ),
      );
    }
    _toChair(g);
    s.chairMs = now();
    s.notice = '${g.nickname} has a chair now.';
    _changed();
  }

  void hush(int me, int other) {
    _host(me);
    _in({Phase.talk});
    if (s.debate != null) _no('wrong_phase');
    s.line.removeWhere((l) => l.playerId == other);
    if (s.step == TalkStep.speaking && s.turn?.playerId == other) _openPour();
    _changed();
  }

  void removeChit(int me, int id) {
    _host(me);
    _in({Phase.talk});
    s.chits.removeWhere((c) => c.id == id);
    for (final c in s.chits) {
      if (c.buildOnId == id) c.buildOnId = null;
    }
    _changed();
  }

  // -------------------------------------------------------------- chairs

  void join(Player p) {
    final id = p.id!;
    if (s.phase == Phase.closed) {
      _no('table_not_found', 'That table is closed.');
    }
    if (s.blocked.contains(id)) {
      _no('table_not_found', 'No table has that code.');
    }
    if (_guest(id) case final g?) {
      g
        ..online = true
        ..awayMs = null
        ..nickname = p.nickname
        ..person = p.person;
      return _changed();
    }
    final old = s.seats.where((x) => x.playerId == id).firstOrNull;
    if (old == null &&
        ((s.rules.open && s.phase != Phase.lobby) ||
            (s.rules.hosted &&
                (s.phase != Phase.lobby || _here.length >= maxSeats)))) {
      return _listen(p);
    }
    if (old != null) {
      if (old.left && _here.length >= maxSeats) {
        _no('table_full', 'All eight chairs are taken.');
      }
      old
        ..left = false
        ..online = true
        ..awayMs = null
        ..nickname = p.nickname
        ..person = p.person
        ..chair = p.chair;
      return _changed();
    }
    if (_here.length >= maxSeats) {
      _no('table_full', 'All eight chairs are taken.');
    }
    s.seats.add(
      SeatState(
        playerId: id,
        nickname: p.nickname,
        person: p.person,
        chair: p.chair,
        joinedMs: now(),
        late: s.phase != Phase.lobby,
        notes: [],
      ),
    );
    _changed();
  }

  void leave(int me) {
    if (_guest(me) case final g?) {
      s.guests!.remove(g);
      s.sent?.removeWhere((c) => c.playerId == me);
      return _changed();
    }
    _drop(_seat(me));
    _changed();
  }

  void sendOut(int me, int other) {
    _host(me);
    if (me == other) _no('wrong_phase');
    s.blocked.add(other);
    if (_guest(other) case final g?) {
      s.guests!.remove(g);
      s.sent?.removeWhere((c) => c.playerId == other);
    } else {
      _drop(_seat(other));
    }
    _changed();
  }

  void giveHost(int me, int other) {
    _host(me);
    s.hostId = _seat(other).playerId;
    _changed();
  }

  void setOnline(int me, bool online) {
    if (_guest(me) case final g?) {
      g
        ..online = online
        ..awayMs = online ? null : now();
      return;
    }
    final seat = seatOf(me);
    if (seat == null || seat.online == online) return;
    seat
      ..online = online
      ..awayMs = online ? null : now();
    // Chairs before clocks: a speaker who drops gets ten more seconds.
    if (!online &&
        s.step == TalkStep.speaking &&
        s.turn?.playerId == me &&
        s.stepEndsMs != null) {
      s.stepEndsMs = s.stepEndsMs! + 10000;
    }
    _changed();
  }

  void _drop(SeatState seat) {
    seat
      ..left = true
      ..online = false;
    s.line.removeWhere((l) => l.playerId == seat.playerId);
    s.holds.removeWhere((h) => h.playerId == seat.playerId);

    if (_here.isEmpty) return _close();
    if (s.hostId == seat.playerId) {
      final next = _here.reduce((a, b) => b.joinedMs < a.joinedMs ? b : a);
      s
        ..hostId = next.playerId
        ..notice = '${seat.nickname} left. ${next.nickname} is the host now.';
    }
    const between = {Phase.lobby, Phase.result, Phase.closed};
    if (_here.length == 1 && !between.contains(s.phase)) {
      s.notice =
          '${seat.nickname} left, and one person cannot be a round table.';
      return _close();
    }
    if (s.debate case final d?) {
      // An empty side in the topic phase can be taken by somebody else.
      if (s.phase == Phase.topic) {
        if (d.aId == seat.playerId) d.aId = null;
        if (d.bId == seat.playerId) d.bId = null;
      } else if (s.step == TalkStep.speaking &&
          s.turn?.playerId == seat.playerId) {
        _endSpeech();
      }
      return;
    }
    if (s.turn?.playerId == seat.playerId) {
      if (s.step == TalkStep.speaking) _openPour();
    }
  }

  void _close() {
    final unfinished = s.pieces.any(
      (p) => !p.removed && p.kind != PieceKind.title,
    );
    s
      ..phase = Phase.closed
      ..endsMs = null
      ..pours = [];
    if (unfinished && s.points.isEmpty) onPlan?.call();
  }

  // --------------------------------------------------------------- topic

  TopicCard spin(TopicSize size, {String? not}) {
    final some = liveDeck
        .where((t) => t.size == size && t.text != not)
        .toList();
    return some[_random.nextInt(some.length)].copyWith();
  }

  void propose(int me, TopicCard card) {
    _seat(me);
    _in({Phase.lobby});
    if (s.hallId != null) _no('wrong_phase', 'The whole hall has one topic.');
    if (s.proposals.length >= 3) {
      _no('limit_reached', 'Three topics are on the table already.');
    }
    final t = card.copyWith(id: _id(), byPlayerId: me);
    s.proposals.add(t);
    _seat(me).topicVote ??= t.id;
    _changed();
  }

  void voteTopic(int me, int topicId) {
    final seat = _seat(me);
    _in({Phase.lobby});
    if (!s.proposals.any((t) => t.id == topicId)) _no('wrong_phase');
    seat.topicVote = topicId;
    _changed();
  }

  void describe(int me, int topicId, List<String> affected, String done) {
    _host(me);
    _in({Phase.lobby, Phase.topic});
    final t = [...s.proposals, ?s.topic].where((t) => t.id == topicId);
    if (t.isEmpty) _no('wrong_phase');
    for (final x in t) {
      x
        ..affected = affected
        ..done = done;
    }
    _changed();
  }

  void setRules(int me, Rules rules) {
    _host(me);
    _in({Phase.lobby});
    s.rules = rules.copyWith(
      turnSeconds: rules.turnSeconds.clamp(10, 90),
      kind: s.rules.kind,
      pace: s.hallId == null ? rules.pace : s.rules.pace,
      open: s.rules.open,
      hosted: s.rules.hosted,
    );
    _changed();
  }

  /// Anyone may change the topic once. Nobody is told who asked.
  void skip(int me) {
    final seat = _seat(me);
    _in({Phase.topic, Phase.think, Phase.talk});
    if (s.debate != null || s.fix != null || s.hallId != null) {
      _no('wrong_phase');
    }
    if (seat.skipped) _no('limit_reached', 'You have changed the topic once.');
    seat.skipped = true;
    final next = spin(s.topic!.size, not: s.topic!.text)..id = _id();
    _clearRound(keepSkips: true);
    s
      ..topic = next
      ..notice = 'Someone asked for another topic.';
    _dealHats();
    _enter(Phase.topic, recipe.topic);
    _changed();
  }

  void start(int me) {
    _host(me);
    _in({Phase.lobby});
    if (_active.length < 2) {
      _no('need_two', 'Two people are enough. One is not.');
    }
    final kind = s.rules.kind;
    if (kind == TableKind.hat && _active.length < 3) {
      _no('need_two', 'A Hat Table needs three people.');
    }
    if (s.proposals.isEmpty) {
      s.topic =
          kind == TableKind.debate
                ? debates[_random.nextInt(debates.length)].copyWith()
                : spin(TopicSize.silly)
            ..id = _id();
    } else {
      int votes(TopicCard t) => _here.where((x) => x.topicVote == t.id).length;
      // The oldest suggestion wins a tie, so a later one must beat it.
      s.topic = s.proposals.reduce((a, b) => votes(b) > votes(a) ? b : a);
    }
    s.notice = null;
    if (kind == TableKind.debate) return _openDebate();
    _dealHats();
    _enter(Phase.topic, s.fix == null ? recipe.topic : recipe.topic + 10);
    _changed();
  }

  void _dealHats() {
    if (s.rules.kind != TableKind.hat) return;
    final here = _here.toList();
    for (final (i, h) in hatsFor(s.topic!, here.length, _random).indexed) {
      here[i].hat = h;
    }
  }

  /// Asks a circle to come. Its people see the table while it is open.
  void call(int me, int circleId) {
    _seat(me);
    _in({Phase.lobby});
    s.circles = {...?s.circles, circleId}.toList();
    _changed();
  }

  // ---------------------------------------------------------------- hall

  /// Makes this one of the tables of a hall, with the hall's topic.
  void joinHall(int hallId, TopicCard topic) {
    s
      ..hallId = hallId
      ..proposals = [topic.copyWith(id: _id(), byPlayerId: s.hostId)];
    _changed();
  }

  /// A line from the hall's host, for everyone at the table.
  void tell(String words) {
    s.notice = words;
    _changed();
  }

  // --------------------------------------------------------------- fixer

  /// Puts a broken plan on the table before anybody starts.
  void bringPlan(Fix fix, TopicCard topic) {
    s
      ..fix = fix
      ..proposals = [topic.copyWith(id: _id(), byPlayerId: s.hostId)];
    for (final p in fix.pieces) {
      if (p.id >= s.nextId) s.nextId = p.id + 1;
    }
    _changed();
  }

  /// The boxes that look cracked to me.
  void crack(int me, List<int> ids) {
    final seat = _seat(me);
    _in({Phase.topic, Phase.think});
    final fix = s.fix;
    if (fix == null || !ids.every((i) => fix.pieces.any((p) => p.id == i))) {
      _no('wrong_phase');
    }
    seat.cracks = ids.toSet().toList();
    _changed();
  }

  // -------------------------------------------------------------- debate

  void _openDebate({Debate? swapped}) {
    final (a, b) = sidesOf(s.topic!.text);
    s
      ..round += swapped == null ? 0 : 1
      ..debate = swapped ?? Debate(sideA: a, sideB: b, words: []);
    _enter(Phase.topic, 18);
    _changed();
  }

  /// Sits down on a side, or stands up again. Nobody is made to speak while
  /// somebody else wants to.
  void takeSide(int me, bool a) {
    _seat(me);
    _in({Phase.topic});
    final d = s.debate;
    if (d == null) _no('wrong_phase');
    final holder = a ? d.aId : d.bId;
    if (holder != null && holder != me) {
      _no('held', '${_name(holder)} has taken that side.');
    }
    if (d.aId == me) d.aId = null;
    if (d.bId == me) d.bId = null;
    if (holder == null) a ? d.aId = me : d.bId = me;
    _seat(me).ready = false;
    _changed();
  }

  void _startDebate() {
    final d = s.debate!;
    final free = [
      for (final x in _active)
        if (x.playerId != d.aId && x.playerId != d.bId) x.playerId,
    ]..shuffle(_random);
    if (d.aId == null && free.isNotEmpty) d.aId = free.removeLast();
    if (d.bId == null && free.isNotEmpty) d.bId = free.removeLast();
    if (d.aId == null || d.bId == null) return _close();
    _enter(Phase.talk, null);
    _nextSpeech();
  }

  /// A opens, B opens, A replies, B replies. Then the others pour.
  void _nextSpeech() {
    final d = s.debate!, n = d.words.length;
    if (n >= 4) {
      s.turn = null;
      if (_audience.isEmpty) return _debateToOwl();
      s
        ..step = TalkStep.pouring
        ..stepStartedMs = now()
        ..stepEndsMs = now() + 14000;
      return;
    }
    final who = n.isEven ? d.aId : d.bId;
    s.turn = Turn(id: _id(), playerId: who, startedMs: now());
    if (seatOf(who) == null) return _endSpeech(); // that chair is empty now
    s
      ..step = TalkStep.speaking
      ..stepStartedMs = now()
      ..stepEndsMs = now() + (n < 2 ? opening : reply) * 1000;
  }

  void _endSpeech() {
    s.debate!.words.add(s.turn?.words?.trim() ?? '');
    _nextSpeech();
  }

  Iterable<SeatState> get _audience => _active.where(
    (x) => x.playerId != s.debate!.aId && x.playerId != s.debate!.bId,
  );

  void pourSides(int me, int a, int b) {
    final seat = _seat(me);
    _in({Phase.talk});
    final d = s.debate;
    if (d == null || s.step != TalkStep.pouring) _no('wrong_phase');
    if (me == d.aId || me == d.bId) _no('own_turn', 'Not for your own side.');
    seat.debatePour = [a.clamp(1, 5), b.clamp(1, 5)];
    if (_audience.every((x) => x.debatePour != null)) _debateToOwl();
    _changed();
  }

  void _debateToOwl() {
    final d = s.debate!;
    final poured = [for (final x in _here) ?x.debatePour];
    if (poured.isNotEmpty) {
      d
        ..tableA = warmth([for (final p in poured) p[0]])
        ..tableB = warmth([for (final p in poured) p[1]]);
    }
    for (final x in s.seats) {
      x.debatePour = null; // forgotten before anyone sees the answer
    }
    s.step = TalkStep.open;
    _enter(Phase.judging, null);
    s.endsMs = now() + _owlSleepsMs;
    _askOwl();
  }

  void _askDebateOwl() {
    final d = s.debate!, round = s.round, ask = judgeDebate;
    // Nothing was heard and nothing was typed: only the table can say.
    if (ask == null || d.words.every((w) => w.isEmpty)) {
      s.owlAsleep = true;
      return;
    }
    ask(s.topic!, d).then(
      (v) {
        if (s.round != round || s.phase != Phase.judging) return;
        d
          ..owlA = v.$1.clamp(0, 100)
          ..owlB = v.$2.clamp(0, 100)
          ..line = v.$3;
      },
      onError: (Object _) {
        if (s.round == round) s.owlAsleep = true;
      },
    );
  }

  /// The same two people, each on the other side.
  void swapSides(int me) {
    _host(me);
    _in({Phase.result});
    final d = s.debate;
    if (d == null) _no('wrong_phase');
    final topic = s.topic!;
    _clearRound();
    s.topic = topic;
    _openDebate(
      swapped: Debate(
        aId: seatOf(d.bId)?.playerId,
        bId: seatOf(d.aId)?.playerId,
        sideA: d.sideA,
        sideB: d.sideB,
        words: [],
      ),
    );
  }

  /// Turns the argument into a problem to solve.
  void makeRound(int me) {
    _host(me);
    _in({Phase.result});
    if (s.debate == null) _no('wrong_phase');
    final t = s.topic!;
    again(me);
    s.rules.kind = TableKind.round;
    s.proposals = [
      TopicCard(
        id: _id(),
        text: 'How do we settle this: ${t.text}',
        size: t.size,
        affected: t.affected,
        done: 'Both sides could live with it.',
        byPlayerId: me,
      ),
    ];
    _changed();
  }

  // --------------------------------------------------------------- clock

  void ready(int me) {
    final seat = _seat(me);
    _in({Phase.topic, Phase.think, Phase.talk, Phase.make});
    final d = s.debate;
    if (s.phase == Phase.talk) {
      // "I have said enough". The clock ends the talk once everybody has.
      if (d != null) _no('wrong_phase');
      seat.ready = true;
      if (s.step == TalkStep.bell) {
        seat.more = false;
        _maybeEndBell(now());
      }
      return _changed();
    }
    seat.ready = true;
    final all = d == null
        ? _active.every((x) => x.ready)
        : [d.aId, d.bId].every((id) => seatOf(id)?.ready ?? false);
    if (all) _next();
    _changed();
  }

  void unready(int me) {
    _seat(me).ready = false;
    _changed();
  }

  void addMinute(int me) {
    _host(me);
    _in({Phase.talk, Phase.make});
    if (s.debate != null) _no('wrong_phase');
    if (s.minutesAdded >= 2) _no('limit_reached', 'Two extra minutes at most.');
    s
      ..minutesAdded += 1
      ..endsMs = max(s.endsMs!, now()) + _minuteMs;
    if (s.step == TalkStep.bell) _openFloor();
    _changed();
  }

  void pause(int me) {
    _host(me);
    if (s.pausedMs != null || s.phase == Phase.judging) _no('wrong_phase');
    s.pausedMs = now();
    _changed();
  }

  void resume(int me) {
    _host(me);
    if (s.waiting) _no('need_two', 'We wait until two people are here.');
    _resume();
  }

  /// After a restart: the time the server was away counts as a pause, and
  /// everyone gets the usual sixty seconds to come back.
  void wake(int savedMs) {
    for (final x in _here) {
      x
        ..online = false
        ..awayMs = now();
    }
    if (s.pausedMs == null) {
      s.pausedMs = min(savedMs, now());
      _resume();
    }
  }

  void _resume() {
    final p = s.pausedMs;
    if (p == null) return;
    final d = now() - p;
    int? on(int? t) => t == null ? null : t + d;
    s
      ..pausedMs = null
      ..waiting = false
      ..startedMs += d
      ..endsMs = on(s.endsMs)
      ..stepStartedMs = on(s.stepStartedMs)
      ..stepEndsMs = on(s.stepEndsMs);
    _changed();
  }

  void _enter(Phase phase, int? seconds) {
    final sign =
        (phase != s.phase || phase == Phase.shape) &&
        phase.index >= Phase.think.index &&
        phase.index <= Phase.seal.index;
    s
      ..phase = phase
      ..startedMs = now()
      ..endsMs = seconds == null
          ? null
          : now() + seconds * 1000 + (sign ? _signMs : 0)
      ..stepStartedMs = null
      ..stepEndsMs = null;
    for (final x in s.seats) {
      x.ready = false;
    }
  }

  /// Moves on from the present phase.
  void _next() {
    switch (s.phase) {
      case Phase.topic when s.debate != null:
        _startDebate();
      // A hat has to be read and a plan has to be looked at, at any pace.
      case Phase.topic
          when recipe.think > 0 ||
              s.fix != null ||
              s.rules.kind == TableKind.hat:
        _enter(Phase.think, max(recipe.think, 12));
      case Phase.topic || Phase.think:
        _enter(Phase.talk, recipe.talk);
        _openFloor();
      case Phase.talk:
        s
          ..turn = null
          ..line = [];
        _toPage();
      case Phase.shape:
        _chooseShape()
            ? _enter(Phase.make, recipe.make)
            : _enter(Phase.shape, recipe.shape);
      case Phase.make:
        s.holds = [];
        for (final x in s.seats) {
          x.seal = null;
        }
        s.notYetReason = null;
        _enter(Phase.seal, recipe.seal);
      case Phase.seal:
        final yes = _active.where((x) => x.seal == true).length;
        s
          ..sealed = yes >= sealNeed(_active.length)
          ..agreedByAll = _active.every((x) => x.seal == true);
        _enter(Phase.judging, null);
        s.endsMs = now() + _owlSleepsMs;
        _askOwl();
      case Phase.judging:
        _finish();
      case Phase.ownPour:
        final r = [for (final x in _here) ?x.ownPour];
        s.ownWarmth = r.isEmpty ? null : warmth(r);
        _finish();
      case _:
        break;
    }
  }

  /// A broken plan has its shape already, so nobody votes for one.
  void _toPage() {
    final fix = s.fix;
    if (fix == null) return _enter(Phase.shape, recipe.shape);
    s
      ..shape = fix.shape
      ..planId = _id()
      ..pieces = [
        for (final p in fix.pieces) p.copyWith(chitId: null, version: 1),
      ];
    _enter(Phase.make, recipe.make);
  }

  /// Called a few times a second.
  void tick() {
    final t = now();
    var changed = false;
    for (final x in _here.toList()) {
      if (!x.online &&
          x.awayMs != null &&
          t - x.awayMs! >= (s.waiting ? _tableHeldMs : _chairHeldMs)) {
        _drop(x);
        changed = true;
      }
    }
    final near = s.guests?.length;
    s.guests?.removeWhere(
      (g) => g.awayMs != null && t - g.awayMs! >= _chairHeldMs,
    );
    changed = changed || near != s.guests?.length;
    // One person alone is not the table: the clock waits for the others.
    final live =
        s.phase.index >= Phase.topic.index && s.phase.index <= Phase.seal.index;
    if (live && s.pausedMs == null && _active.length < 2) {
      s
        ..pausedMs = t
        ..waiting = true;
      changed = true;
    } else if (s.waiting && (_active.length >= 2 || !live)) {
      _resume();
    }
    if (s.phase == Phase.closed || s.pausedMs != null) {
      if (changed) _changed();
      return;
    }
    final leases = s.holds.length;
    s.holds.removeWhere((h) => h.untilMs <= t);
    changed = changed || leases != s.holds.length;

    if (s.debate != null &&
        (s.phase == Phase.talk || s.phase == Phase.judging)) {
      changed = _tickDebate(t) || changed;
    } else if (s.phase == Phase.talk) {
      changed = _tickTalk(t) || changed;
    } else if (s.phase == Phase.judging) {
      if (_verdict != null && t - s.startedMs >= _owlLeastMs) {
        _next();
        changed = true;
      } else if (t >= s.endsMs!) {
        _owlSleeps();
        changed = true;
      } else {
        _askOwl(); // only does something after a restart
      }
    } else if (s.endsMs != null && t >= s.endsMs!) {
      _next();
      changed = true;
    }
    if (s.phase == Phase.result && s.verdict == null && s.debate == null) {
      _askOwl();
    }
    changed = _seatListeners() || changed;
    changed = _rotate(t) || changed;
    if (changed) _changed();
  }

  bool _tickDebate(int t) {
    if (s.phase == Phase.talk) {
      if (t < s.stepEndsMs!) return false;
      s.step == TalkStep.speaking ? _endSpeech() : _debateToOwl();
      return true;
    }
    final d = s.debate!;
    final heard = d.owlA != null || s.owlAsleep;
    if (!(heard && t - s.startedMs >= _owlLeastMs) && t < s.endsMs!) {
      _askOwl(); // only does something after a restart
      return false;
    }
    s.owlAsleep = d.owlA == null;
    _enter(Phase.result, null);
    return true;
  }

  // ---------------------------------------------------------------- talk

  void _openFloor() {
    s
      ..step = TalkStep.open
      ..turn = null
      ..stepStartedMs = null
      ..stepEndsMs = null;
  }

  bool _tickTalk(int t) {
    switch (s.step) {
      case TalkStep.open:
        // Whoever stands in the line gets their turn, also after the time.
        if (s.line.isNotEmpty) {
          _startTurn(s.line.removeAt(0));
          return true;
        }
        if (t >= s.endsMs!) {
          // The tables of a hall wait for each other: one more minute at most.
          s.hallId != null && s.bells > 0 ? _next() : _ringBell();
          return true;
        }
        if (_active.every((x) => x.ready)) {
          _next();
          return true;
        }
        return false; // nobody is pushed to speak
      case TalkStep.speaking:
        if (t < s.stepEndsMs!) return false;
        _openPour();
        return true;
      case TalkStep.pouring:
        return _maybeClosePour(t) || _askScribe(t);
      case TalkStep.answer:
        if (t < s.stepEndsMs!) return false;
        _openFloor();
        return true;
      case TalkStep.bell:
        return _maybeEndBell(t);
    }
  }

  void _ringBell() {
    for (final x in s.seats) {
      x.more = x.ready ? false : null; // they have said so already
    }
    s
      ..step = TalkStep.bell
      ..stepStartedMs = now()
      ..stepEndsMs = now() + _bellMs;
  }

  void moreTalk(int me) {
    final seat = _seat(me);
    _in({Phase.talk});
    if (s.step != TalkStep.bell) _no('wrong_phase');
    seat
      ..more = true
      ..ready = false;
    _maybeEndBell(now());
    _changed();
  }

  /// A tie goes on talking, so nobody is cut off. Silence makes the plan.
  bool _maybeEndBell(int t) {
    if (t < s.stepEndsMs! && _active.any((x) => x.more == null)) return false;
    final more = _active.where((x) => x.more == true).length;
    final enough = _active.where((x) => x.more == false).length;
    if (more == 0 || more < enough) {
      _next();
      return true;
    }
    for (final x in s.seats) {
      x.ready = false;
    }
    s
      ..bells += 1
      ..startedMs =
          t -
          _signMs // no sign: the same page goes on
      ..endsMs = t + _minuteMs
      ..notice = 'One more minute.';
    _openFloor();
    return true;
  }

  /// Asking at the bell is a wish to go on. After the time and before the bell
  /// nobody new joins the line, or it would never end.
  void _stillOpen(SeatState seat) {
    if (s.step == TalkStep.bell) {
      s.bells += 1;
      _openFloor();
    } else if (now() >= s.endsMs! &&
        !s.line.any((l) => l.playerId == seat.playerId)) {
      _no('wrong_phase', 'The time is up. Ask for more when the bell rings.');
    }
    seat.ready = false;
  }

  /// Fewest turns so far goes first, then whoever pressed most often while
  /// others spoke, then whoever asked first.
  void _sortLine() {
    int turns(LineEntry e) =>
        e.playerId == null ? 1 << 20 : seatOf(e.playerId)?.turns ?? 0;
    s.line.sort((a, b) {
      final d = turns(a) - turns(b), p = b.presses - a.presses;
      return d != 0
          ? d
          : p != 0
          ? p
          : a.askedMs - b.askedMs;
    });
  }

  /// One press for each turn of somebody else: wanting it longer counts,
  /// hammering the button does not.
  bool _mayPress(LineEntry l) =>
      s.turn != null &&
      s.turn!.playerId != l.playerId &&
      s.turn!.id != l.pressedIn;

  void askToSpeak(int me, {int? buildOn, int? noteId}) {
    final seat = _seat(me);
    _in({Phase.talk});
    if (s.debate != null) _no('wrong_phase');
    final old = s.line.where((l) => l.playerId == me).firstOrNull;
    if (s.rules.kind == TableKind.silent && old == null) {
      _no('wrong_phase', 'This table only types.');
    }
    if (s.turn?.playerId == me && s.step != TalkStep.answer) _no('own_turn');
    _checkBuild(buildOn);
    _stillOpen(seat);
    if (old != null) {
      old
        ..buildOnId = buildOn ?? old.buildOnId
        ..noteId = noteId ?? old.noteId;
      // Choosing a note is not pressing the button again.
      if (buildOn == null && noteId == null && _mayPress(old)) {
        old
          ..presses += 1
          ..pressedIn = s.turn?.id;
      }
      _sortLine();
    } else {
      s.line.add(
        LineEntry(
          playerId: me,
          askedMs: now(),
          pressedIn: s.turn?.id,
          buildOnId: buildOn,
          noteId: noteId,
        ),
      );
      _sortLine();
    }
    _changed();
  }

  void typeTurn(int me, ChitKind kind, String text, {int? buildOn}) {
    final seat = _seat(me);
    _in({Phase.talk});
    if (s.debate != null) {
      // A debater without a microphone writes the speech instead.
      if (s.step != TalkStep.speaking) _no('wrong_phase');
      if (s.turn?.playerId != me) _no('not_speaker', 'It is not your turn.');
      final said = s.turn!.words?.trim() ?? '';
      s.turn!.words = '$said ${_line(text, 400)}'.trim();
      _endSpeech();
      return _changed();
    }
    if (!s.rules.allowTyped && s.rules.kind != TableKind.silent) {
      _no('wrong_phase', 'This table only speaks.');
    }
    if (s.turn?.playerId == me && s.step != TalkStep.answer) _no('own_turn');
    _checkBuild(buildOn);
    final clean = _line(text, 240);
    _stillOpen(seat);
    final old = s.line.where((l) => l.playerId == me).firstOrNull;
    s.line.remove(old);
    s.line.add(
      LineEntry(
        playerId: me,
        askedMs: old?.askedMs ?? now(),
        presses: old?.presses ?? 1,
        pressedIn: old?.pressedIn ?? s.turn?.id,
        buildOnId: buildOn,
        kind: kind,
        text: clean,
      ),
    );
    _sortLine();
    _changed();
  }

  void _checkBuild(int? id) {
    if (id != null && !s.chits.any((c) => c.id == id)) _no('wrong_phase');
  }

  bool get totaMaySpeak =>
      s.rules.tota &&
      s.phase == Phase.talk &&
      now() < s.endsMs! &&
      !s.lastWasTota &&
      !s.line.any((l) => l.playerId == null) &&
      (s.totaTurns + 1) * 4 <= s.turnCount + 1;

  void totaJoins(String words) {
    if (!totaMaySpeak) _no('wrong_phase', 'Tota has to wait his turn.');
    s.line.add(
      LineEntry(
        askedMs: now(),
        kind: ChitKind.idea,
        text: _line(words, 240),
      ),
    );
    _sortLine();
    _changed();
  }

  void stepOut(int me) {
    _seat(me);
    s.line.removeWhere((l) => l.playerId == me);
    _changed();
  }

  void _startTurn(LineEntry e) {
    final seat = seatOf(e.playerId);
    seat?.turns += 1;
    final note = seat?.notes.where((n) => n.id == e.noteId).firstOrNull;
    final short = e.text != null && e.text!.length <= 80;
    s
      ..turnCount += 1
      ..lastWasTota = e.playerId == null
      ..totaTurns += e.playerId == null ? 1 : 0
      ..notice = null
      ..turn = Turn(
        id: _id(),
        playerId: e.playerId,
        byTota: e.playerId == null,
        startedMs: now(),
        kind: e.kind ?? note?.kind,
        text: short ? e.text : null,
        words: e.text,
        buildOnId: e.buildOnId,
        typed: e.text != null,
      );
    _pendingNote = note?.text;
    if (e.text != null) return _openPour();
    s
      ..step = TalkStep.speaking
      ..stepStartedMs = now()
      ..stepEndsMs = now() + s.rules.turnSeconds * 1000;
  }

  String? _pendingNote;
  int? _scribed; // the turn the scribe is busy with

  void done(int me) {
    _in({Phase.talk});
    if (s.step != TalkStep.speaking) _no('wrong_phase');
    if (s.turn?.playerId != me) _no('not_speaker', 'It is not your turn.');
    s.debate == null ? _openPour() : _endSpeech();
    _changed();
  }

  /// Words so far, from speech to text. Never decides anything.
  void heard(int turnId, String words) {
    final t = s.turn;
    if (t == null || t.id != turnId) return;
    t.words = words.length > 2000 ? words.substring(0, 2000) : words;
  }

  void _openPour() {
    final t = s.turn!;
    t.seconds = ((now() - t.startedMs) / 1000).round();
    s
      ..pours = []
      ..step = TalkStep.pouring
      ..stepStartedMs = now()
      ..stepEndsMs = now() + recipe.pour * 1000;
  }

  /// People speak, and the scribe writes the one line, so nobody has to type.
  /// Whoever said it can change it. Without words or a scribe they write it.
  bool _askScribe(int t) {
    final turn = s.turn!;
    if (turn.text != null || turn.byHand || _scribed == turn.id) return false;
    final since = t - s.stepStartedMs!;
    // The last words are still on their way from the ear.
    if (!turn.typed && since < _lastWordsMs) return false;
    final words = turn.words?.trim() ?? '';
    if (words.isEmpty && _pendingNote != null) {
      turn.text = _pendingNote;
      return true;
    }
    if (words.isEmpty && since < 2 * _lastWordsMs) return false;
    void byHand() {
      // Tota does not write, and neither does somebody who has gone.
      seatOf(turn.playerId)?.online ?? false
          ? turn.byHand = true
          : turn.text = _firstLine(words);
    }

    if (words.isEmpty || scribe == null) {
      byHand();
      return true;
    }
    _scribed = turn.id;
    bool waits() =>
        s.turn?.id == turn.id &&
        s.step == TalkStep.pouring &&
        turn.text == null;
    scribe!(s.topic!.text, words).then(
      (made) {
        if (!waits()) return;
        final line = _firstLine(made?.$2.replaceAll(RegExp(r'\s+'), ' '));
        if (line == null) {
          byHand();
        } else {
          turn
            ..kind ??= made!.$1
            ..text = line;
        }
        _changed();
      },
      onError: (Object _) {
        if (!waits()) return;
        byHand();
        _changed();
      },
    );
    return false;
  }

  /// The author's own words win over the scribe's, also after the pouring.
  void renameChit(int me, int chitId, String text) {
    _seat(me);
    _in({Phase.talk, Phase.shape, Phase.make});
    final c = s.chits.where((c) => c.id == chitId).firstOrNull;
    if (c == null) _no('wrong_phase');
    if (c.authorId != me) _no('not_speaker', 'Only its author changes a chit.');
    c.text = _line(text, 80);
    _changed();
  }

  void nameChit(int me, int turnId, ChitKind kind, String text) {
    _in({Phase.talk});
    final t = s.turn;
    if (t == null || t.id != turnId || s.step == TalkStep.answer) {
      _no('wrong_phase');
    }
    if (t.playerId != me) _no('not_speaker', 'It is not your turn.');
    t
      ..kind = kind
      ..text = _line(text, 80);
    _maybeClosePour(now());
    _changed();
  }

  Iterable<SeatState> get _pourers =>
      _active.where((x) => x.playerId != s.turn?.playerId);

  /// 1 to 5, or 0 to skip. The last pour wins.
  void pour(int me, int turnId, int value) {
    if (!s.rules.hosted || _guest(me) == null) _seat(me);
    _in({Phase.talk});
    final t = s.turn;
    if (t == null || t.id != turnId || s.step != TalkStep.pouring) {
      _no('wrong_phase');
    }
    if (t.playerId == me) _no('own_turn', 'Nobody pours for their own idea.');
    s.pours
      ..removeWhere((p) => p.playerId == me)
      ..add(PourEntry(playerId: me, value: value.clamp(0, 5)));
    _maybeClosePour(now());
    _changed();
  }

  bool _maybeClosePour(int t) {
    if (s.step != TalkStep.pouring) return false;
    final turn = s.turn!;
    final named = turn.text != null;
    final all = _pourers.every(
      (x) => s.pours.any((p) => p.playerId == x.playerId),
    );
    final late = t >= s.stepEndsMs!;
    // A speaker who is still writing the one line gets a little longer.
    if (!(named && (all || late)) && t < s.stepEndsMs! + _namingGraceMs) {
      return false;
    }
    for (final x in _pourers) {
      x.pourChances++;
      if (s.pours.any((p) => p.playerId == x.playerId && p.value > 0)) {
        x.poursMade++;
      }
    }
    final values = [
      for (final p in s.pours)
        if (p.value > 0) p.value,
    ];
    s.pours = []; // forgotten here, before anyone sees the answer
    final text = turn.text ?? _pendingNote ?? _firstLine(turn.words);
    if (text == null) {
      _openFloor(); // nothing was said and nothing was written
      return true;
    }
    turn.text = text;
    final chit = ChitView(
      id: _id(),
      authorId: turn.playerId,
      byTota: turn.byTota,
      kind: turn.kind ?? ChitKind.idea,
      text: text,
      buildOnId: turn.buildOnId,
      warmth: warmth(values),
      pours: values.length,
      words: turn.words,
      seconds: turn.seconds,
      typed: turn.typed,
    );
    s.chits.add(chit);
    turn.chitId = chit.id;
    s
      ..step = TalkStep.answer
      ..stepStartedMs = t
      ..stepEndsMs = t + _answerMs;
    return true;
  }

  static String? _firstLine(String? words) {
    final w = words?.trim() ?? '';
    if (w.isEmpty) return null;
    if (w.length <= 80) return w;
    final cut = w.lastIndexOf(' ', 79);
    return '${w.substring(0, cut < 40 ? 79 : cut)}…';
  }

  String _line(String text, int most) {
    final t = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (t.isEmpty) _no('empty', 'Write a few words first.');
    if (t.length > most) _no('limit_reached', 'At most $most characters.');
    return t;
  }

  void saveNote(int me, ChitKind kind, String text) {
    final seat = _seat(me);
    _in({Phase.topic, Phase.think, Phase.talk});
    if (seat.notes.length >= 12) _no('limit_reached', 'Twelve notes at most.');
    seat.notes.add(NoteItem(id: _id(), kind: kind, text: _line(text, 80)));
    _changed();
  }

  // ---------------------------------------------------------------- pick

  void voteShape(int me, PlanShape shape) {
    final seat = _seat(me);
    _in({Phase.shape});
    if (s.tied?.contains(shape) == false) _no('wrong_phase');
    seat.shapeVote = shape;
    if (_active.every((x) => x.shapeVote != null)) {
      s.endsMs = min(s.endsMs!, now() + _settleMs);
    }
    _changed();
  }

  /// False when it is a tie: then the table votes again between those. A
  /// second tie is decided by a coin, and everybody is told so.
  bool _chooseShape() {
    int votes(PlanShape p) => _here.where((x) => x.shapeVote == p).length;
    final all = s.tied ?? PlanShape.values;
    final most = all.map(votes).reduce(max);
    final top = all.where((p) => votes(p) == most).toList();
    if (most == 0 && s.tied == null) {
      s.shape = PlanShape.flowchart; // nobody chose anything
    } else if (top.length == 1) {
      s.shape = top.single;
    } else if (s.tied == null) {
      s.tied = top;
      for (final x in s.seats) {
        x.shapeVote = null;
      }
      return false;
    } else {
      s
        ..shape = top[_random.nextInt(top.length)]
        ..byLot = true;
    }
    s.planId = _id();
    s.pieces = [
      PlanPiece(id: _id(), kind: PieceKind.title, text: 'Our plan', version: 1),
    ];
    return true;
  }

  // ---------------------------------------------------------------- make

  PlanPiece _piece(int id) =>
      s.pieces.where((p) => p.id == id && !p.removed).firstOrNull ??
      _no('old_version', 'That box is gone.');

  void _free(int me, int id) {
    final h = s.holds.where((h) => h.pieceId == id).firstOrNull;
    if (h != null && h.playerId != me && h.untilMs > now()) {
      _no('held', '${_name(h.playerId)} is moving this box.');
    }
  }

  void hold(int me, int id) {
    _seat(me);
    _in({Phase.make});
    _piece(id);
    _free(me, id);
    s.holds
      ..removeWhere((h) => h.pieceId == id || h.playerId == me)
      ..add(Hold(pieceId: id, playerId: me, untilMs: now() + _leaseMs));
    _changed();
  }

  void release(int me, int id) {
    _seat(me);
    s.holds.removeWhere((h) => h.pieceId == id && h.playerId == me);
    _changed();
  }

  /// Adds (id 0) or changes a piece. An edit names the version it was based on.
  PlanPiece put(int me, PlanPiece raw) {
    _seat(me);
    _in({Phase.make});
    double at(double v) => v.isFinite ? v.clamp(0, 100).toDouble() : 50;
    final old = raw.id == 0 ? null : _piece(raw.id);
    if (old != null) {
      _free(me, old.id);
      if (old.version != raw.version) {
        _no('old_version', 'Someone changed this box. Your words are kept.');
      }
    } else if (raw.kind == PieceKind.title) {
      _no('wrong_phase');
    }
    final live = s.pieces.where((p) => !p.removed && p.id != raw.id).toList();
    if (old == null &&
        raw.chitId != null &&
        live.any((p) => p.chitId == raw.chitId)) {
      _no('held', 'That one is on the board already.');
    }
    final kind = old?.kind ?? raw.kind;
    int count(bool Function(PlanPiece) f) => live.where(f).length;
    if (boxKinds.contains(kind) &&
        count((p) => boxKinds.contains(p.kind)) >= 20) {
      _no('limit_reached', 'Twenty boxes at most.');
    }
    if (kind == PieceKind.pin && count((p) => p.kind == kind) >= 6) {
      _no('limit_reached', 'Six pins at most.');
    }
    if (kind == PieceKind.stroke && count((p) => p.kind == kind) >= 400) {
      _no('limit_reached', 'The page is full of ink.');
    }
    String? text;
    if (kind != PieceKind.arrow && kind != PieceKind.stroke) {
      text = _line(raw.text ?? '', kind == PieceKind.title ? 60 : 120);
      final used = live.fold(0, (n, p) => n + (p.text?.length ?? 0));
      if (used + text.length > 1200) {
        _no('limit_reached', '1,200 characters at most.');
      }
    }
    if (kind == PieceKind.arrow) {
      bool box(int? id) =>
          live.any((p) => p.id == id && boxKinds.contains(p.kind));
      if (raw.fromId == raw.toId || !box(raw.fromId) || !box(raw.toId)) {
        _no('wrong_phase', 'An arrow joins two boxes.');
      }
      if (live.any((p) => p.fromId == raw.fromId && p.toId == raw.toId)) {
        _no('limit_reached', 'Those two are joined already.');
      }
    }
    final points = raw.points;
    if (kind == PieceKind.stroke &&
        (points == null || points.length < 4 || points.length > 600)) {
      _no('limit_reached', 'That line is too long.');
    }
    if (raw.chitId != null && !s.chits.any((c) => c.id == raw.chitId)) {
      _no('wrong_phase');
    }
    final label = raw.label?.trim();
    final made = PlanPiece(
      id: old?.id ?? _id(),
      kind: kind,
      text: text,
      x: at(raw.x),
      y: at(raw.y),
      fromId: raw.fromId,
      toId: raw.toId,
      label: label == null || label.length <= 12
          ? label
          : label.substring(0, 12),
      points: kind == PieceKind.stroke ? points!.map(at).toList() : null,
      pen: raw.pen.clamp(0, 3),
      chitId: old == null ? raw.chitId : old.chitId, // credit survives edits
      version: (old?.version ?? 0) + 1,
    );
    _write(me, old, made);
    s.holds.removeWhere((h) => h.pieceId == made.id && h.playerId == me);
    _changed();
    return made;
  }

  void _write(int me, PlanPiece? old, PlanPiece made, {bool remember = true}) {
    final i = s.pieces.indexWhere((p) => p.id == made.id);
    i < 0 ? s.pieces.add(made) : s.pieces[i] = made;
    if (remember) {
      (_undo[me] ??= []).add((
        before: old?.copyWith(),
        id: made.id,
        version: made.version,
      ));
    }
    for (final x in s.seats) {
      x.ready = false; // the page changed, so reading it together must wait
    }
  }

  void remove(int me, int id) {
    _seat(me);
    _in({Phase.make});
    final p = _piece(id);
    if (p.kind == PieceKind.title) _no('wrong_phase');
    _free(me, id);
    for (final a in s.pieces.where(
      (a) => !a.removed && (a.fromId == id || a.toId == id),
    )) {
      a
        ..removed = true
        ..version += 1;
    }
    _write(me, p, p.copyWith(removed: true, version: p.version + 1));
    _changed();
  }

  /// Takes back your own last action, if nobody has changed that box since.
  void undo(int me) {
    _seat(me);
    _in({Phase.make});
    final mine = _undo[me];
    if (mine == null || mine.isEmpty) _no('nothing', 'Nothing to take back.');
    final last = mine.removeLast();
    final p = s.pieces.firstWhere((p) => p.id == last.id);
    if (p.version != last.version) {
      _no('old_version', 'Someone has changed that box since.');
    }
    _free(me, p.id);
    final back = last.before ?? p.copyWith(removed: true);
    _write(me, null, back.copyWith(version: p.version + 1), remember: false);
    _changed();
  }

  bool mayMove(int me, int? pieceId) =>
      s.phase == Phase.make &&
      seatOf(me) != null &&
      (pieceId == null ||
          s.holds.any((h) => h.pieceId == pieceId && h.playerId == me));

  // ---------------------------------------------------------------- seal

  void seal(int me, bool yes, String? reason) {
    final seat = _seat(me);
    _in({Phase.seal});
    seat.seal = yes;
    if (!yes && !s.notYetUsed) {
      s
        ..notYetUsed = true
        ..notYetReason = reason;
      _enter(Phase.make, 30);
      return _changed();
    }
    if (_active.every((x) => x.seal != null)) _next();
    _changed();
  }

  // ----------------------------------------------------------------- owl

  void _askOwl() {
    if (_judging || s.verdict != null || s.topic == null) return;
    _judging = true;
    if (s.debate != null) return _askDebateOwl();
    final round = s.round;
    judge((
      topic: s.topic!,
      shape: s.shape,
      pieces: [for (final p in s.pieces) p.copyWith()],
      agreedByAll: s.agreedByAll && s.sealed,
    )).then(
      (v) {
        if (s.round != round) return;
        _verdict = v;
        if (s.phase == Phase.result || s.phase == Phase.closed) {
          s.verdict = v;
          onPlan?.call();
          _changed();
        }
      },
      onError: (Object _) {
        if (s.round != round || s.phase != Phase.judging) return;
        _owlSleeps();
        _changed();
      },
    );
  }

  void _owlSleeps() {
    s.owlAsleep = true;
    _enter(Phase.ownPour, _ownPourMs ~/ 1000);
  }

  void pourOwn(int me, int value) {
    _seat(me).ownPour = value.clamp(1, 5);
    _in({Phase.ownPour});
    if (_active.every((x) => x.ownPour != null)) _next();
    _changed();
  }

  void _finish() {
    s
      ..verdict = _verdict
      ..points = pointsFor(
        seats: _here.toList(),
        chits: s.chits,
        pieces: s.pieces,
      );
    _enter(Phase.result, null);
    onPlan?.call();
  }

  // --------------------------------------------------------------- again

  void again(int me) {
    _host(me);
    _in({Phase.result});
    if (s.hallId != null) _no('wrong_phase', 'The hall comes next.');
    _clearRound();
    s
      ..round += 1
      ..topic = null
      ..proposals = [];
    // The broken plan is mended; the next one is an ordinary table.
    if (s.rules.kind == TableKind.fixer) s.rules.kind = TableKind.round;
    _enter(Phase.lobby, null);
    _changed();
  }

  void _clearRound({bool keepSkips = false}) {
    _undo.clear();
    _judging = false;
    _verdict = null;
    s
      ..step = TalkStep.open
      ..minutesAdded = 0
      ..line = []
      ..turn = null
      ..turnCount = 0
      ..totaTurns = 0
      ..lastWasTota = false
      ..pours = []
      ..chits = []
      ..shape = null
      ..tied = null
      ..byLot = false
      ..bells = 0
      ..planId = null
      ..pieces = []
      ..holds = []
      ..notYetUsed = false
      ..notYetReason = null
      ..sealed = false
      ..agreedByAll = false
      ..verdict = null
      ..owlAsleep = false
      ..ownWarmth = null
      ..points = []
      ..savedPlanId = null
      ..debate = null
      ..notice = null;
    if (!keepSkips) s.fix = null;
    s.seats.removeWhere((x) => x.left);
    for (final x in s.seats) {
      x
        ..late = false
        ..turns = 0
        ..ready = false
        ..skipped = keepSkips && x.skipped
        ..topicVote = null
        ..notes = []
        ..more = null
        ..shapeVote = null
        ..seal = null
        ..pourChances = 0
        ..poursMade = 0
        ..hat = null
        ..cracks = null
        ..debatePour = null
        ..ownPour = null;
    }
  }

  // ---------------------------------------------------------------- view

  List<SeatView> seatViews() => [
    for (final x in _here)
      SeatView(
        playerId: x.playerId,
        nickname: x.nickname,
        person: x.person,
        chair: x.chair,
        host: x.playerId == s.hostId,
        online: x.online,
        turns: x.turns,
        notes: x.notes.length,
        ready: x.ready,
        sealed: x.seal == true,
        topicVote: x.topicVote,
        hat: s.phase == Phase.result ? x.hat : null,
      ),
  ];

  /// What [me] may see. Null is the big screen: public things only.
  TableView view(int? me) {
    final seat = seatOf(me);
    final votes = <String, int>{}, cracks = <String, int>{};
    final d = s.debate;
    for (final x in _here) {
      if (x.shapeVote case final v?) {
        votes[v.name] = (votes[v.name] ?? 0) + 1;
      }
      for (final id in x.cracks ?? const <int>[]) {
        cracks['$id'] = (cracks['$id'] ?? 0) + 1;
      }
    }
    return TableView(
      sittingId: s.sittingId,
      code: s.code,
      seq: s.seq,
      round: s.round,
      rules: s.rules,
      meId: seat?.playerId,
      hostId: s.hostId,
      seats: seatViews(),
      phase: s.phase,
      step: s.step,
      startedMs: s.startedMs,
      endsMs: s.endsMs,
      paused: s.pausedMs != null,
      waiting: s.waiting,
      moreCount: _active.where((x) => x.more == true).length,
      enoughCount: _active.where((x) => x.ready).length,
      myMore: seat?.more,
      stepStartedMs: s.stepStartedMs,
      stepEndsMs: s.stepEndsMs,
      topic: s.topic,
      proposals: s.proposals,
      line: [for (final l in s.line) l.playerId ?? 0],
      asked: [for (final l in s.line) l.presses],
      mayPress: s.line.any(
        (l) => l.playerId == me && me != null && _mayPress(l),
      ),
      turn: s.turn,
      pourCount: d == null
          ? s.pours.length
          : _here.where((x) => x.debatePour != null).length,
      pourNeed: s.step != TalkStep.pouring
          ? 0
          : d == null
          ? _pourers.length
          : _audience.length,
      myPour: s.pours.where((p) => p.playerId == me).firstOrNull?.value,
      myNotes: seat?.notes ?? [],
      chits: s.chits,

      shape: s.shape,
      shapeVotes: votes,
      tied: s.tied,
      byLot: s.byLot,
      myShape: seat?.shapeVote,
      planId: s.planId,
      pieces: [
        for (final p in s.pieces)
          if (!p.removed) p,
      ],
      holds: s.holds,
      sealCount: _active.where((x) => x.seal == true).length,
      sealNeed: sealNeed(_active.length),
      mySeal: seat?.seal,
      notYetUsed: s.notYetUsed,
      notYetReason: s.notYetReason,
      agreedByAll: s.agreedByAll,
      verdict: s.verdict,
      owlAsleep: s.owlAsleep,
      ownWarmth: s.ownWarmth,
      points: s.points,
      savedPlanId: s.savedPlanId,
      notice: s.notice,
      canSkip:
          seat != null &&
          !seat.skipped &&
          s.debate == null &&
          s.fix == null &&
          s.hallId == null,
      // The numbers wait until the owl has spoken too.
      debate: s.phase == Phase.result
          ? d
          : d?.copyWith(tableA: null, tableB: null, owlA: null, owlB: null),
      debatePoured: seat?.debatePour != null,
      fix: s.fix,
      cracks: cracks,
      myCracks: seat?.cracks ?? [],
      myHat: seat?.hat,
      hallId: s.hallId,
      look: s.look,
      cup: s.cup,
      guest: _guest(me) != null,
      guests: [
        for (final g in s.guests ?? const <Guest>[])
          GuestView(
            playerId: g.playerId,
            nickname: g.nickname,
            person: g.person,
            // Why somebody wants a chair is for the host and themselves.
            why: me != null && (me == s.hostId || me == g.playerId)
                ? g.why
                : null,
          ),
      ],
      sent: me != null && me == s.hostId ? s.sent ?? [] : [],
    );
  }
}
