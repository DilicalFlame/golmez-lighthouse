import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../endpoints/public_endpoint.dart' show forEveryone;
import '../generated/protocol.dart';
import '../score/score.dart';
import 'tables.dart';

const hallMost = 120;

/// 100 when everyone took as many turns, less when a few took them all.
int? evenness(List<int> turns) {
  final sum = turns.fold(0, (a, b) => a + b);
  if (sum == 0) return null;
  final squares = turns.fold(0, (a, b) => a + b * b);
  return (100 * sum * sum / (turns.length * squares)).round();
}

/// Several tables with one topic and one host, who walks between them.
class LiveHall {
  LiveHall(this.row);
  Hall row;
  Future<void> _saving = Future.value();
  final _opening = <int, Future<LiveTable>>{};
  final _random = Random.secure();

  /// The first plan of each table, by sitting.
  Map<int, Plan> _plans = {};
  int _readMs = 0;

  bool get closed => row.stage == HallStage.closed;
  HallSeat? seatOf(int? me) =>
      row.people.where((p) => p.playerId == me).firstOrNull;

  bool fullFor(int me) =>
      me != row.hostId && seatOf(me) == null && row.people.length >= hallMost;

  Never _no(String code, [String message = 'Not now.']) =>
      throw TableException(code: code, message: message);

  Future<void> _save(Session session) =>
      _saving = _saving.catchError((_) {}).then((_) async {
        await Hall.db.updateRow(session, row);
      });

  Future<void> join(Session session, Player p) async {
    if (p.id == row.hostId) return;
    final old = seatOf(p.id);
    if (old != null) {
      old
        ..nickname = p.nickname
        ..person = p.person;
      return _save(session);
    }
    if (fullFor(p.id!)) _no('table_full', 'The hall is full.');
    final seat = HallSeat(
      playerId: p.id!,
      nickname: p.nickname,
      person: p.person,
    );
    if (row.stage != HallStage.seating) {
      // Whoever comes late goes where the fewest sit.
      int at(int n) => row.people.where((x) => x.table == n).length;
      final n = [
        for (var i = 1; i <= row.sittings.length; i++) i,
      ].reduce((a, b) => at(b) < at(a) ? b : a);
      if (at(n) >= 8) _no('table_full', 'Every table is full.');
      seat.table = n;
    }
    row.people.add(seat);
    await _save(session);
  }

  Future<void> leave(Session session, int me) async {
    if (row.stage == HallStage.seating) {
      row.people.removeWhere((p) => p.playerId == me);
      await _save(session);
    }
  }

  /// Four to eight make two small tables, so a hall can be shown to a few.
  int get tablesNow {
    final n = row.people.length;
    return n >= 4 && n <= 8 ? 2 : tableSizes(n).length;
  }

  Future<void> seatEveryone(Session session) async {
    if (row.stage != HallStage.seating) _no('wrong_phase');
    if (row.people.length < 2) _no('need_two', 'Two people are enough.');
    final n = tablesNow;
    final mixed = [...row.people]..shuffle(_random);
    for (final (i, p) in mixed.indexed) {
      p.table = i % n + 1;
    }
    row
      ..sittings = List.filled(n, 0, growable: true)
      ..stage = HallStage.working;
    await _save(session);
  }

  /// "I am here". The first to arrive opens the table and is its host.
  Future<int> sit(Session session, Player p) async {
    final n = seatOf(p.id)?.table;
    if (n == null || row.stage != HallStage.working) _no('wrong_phase');
    final t = await (_opening[n] ??= _table(session, n, p).whenComplete(() {
      _opening.remove(n);
    }));
    t.engine.join(p);
    return t.s.sittingId;
  }

  Future<LiveTable> _table(Session session, int n, Player p) async {
    final id = row.sittings[n - 1];
    if (id != 0) {
      try {
        return await Tables.get(session, id);
      } on TableException {
        // Everybody had left. Without a plan the table may begin again.
        await _read(session, always: true);
        if (_plans[id] != null) rethrow;
      }
    }
    final t = await Tables.open(session, p, Rules(pace: row.pace));
    t.engine.joinHall(row.id!, row.topic);
    row.sittings[n - 1] = t.s.sittingId;
    await _save(session);
    return t;
  }

  Iterable<LiveTable> get _awake =>
      row.sittings.map(Tables.awake).whereType<LiveTable>();

  Future<void> tell(Session session, String words) async {
    row.message = words;
    for (final t in _awake) {
      t.engine.tell(words);
    }
    await _save(session);
  }

  /// One more minute for table [n], or for all. Tables that are not talking or
  /// making do not need it.
  int addMinute(int? n) {
    var given = 0;
    for (final (i, id) in row.sittings.indexed) {
      final t = Tables.awake(id);
      if (t == null || (n != null && n != i + 1)) continue;
      try {
        t.engine.addMinute(t.s.hostId);
        given++;
      } on TableException {
        continue;
      }
    }
    return given;
  }

  /// Relay: every plan being made moves to the next table, once.
  Future<void> swap(Session session) async {
    if (row.stage != HallStage.working || row.swapped) _no('wrong_phase');
    final making = [
      for (final t in _awake)
        if (t.s.phase == Phase.make && t.s.pausedMs == null) t.engine,
    ];
    if (making.length < 2 || making.length < row.sittings.length) {
      _no('wrong_phase', 'Every table must be making its plan.');
    }
    final halves = [for (final e in making) e.handOver()];
    for (final (i, e) in making.indexed) {
      e.takeOver(halves[(i + 1) % halves.length]);
    }
    row.swapped = true;
    await _save(session);
  }

  /// Working, then pouring, then the owl's scores, then good night.
  Future<void> next(Session session) async {
    switch (row.stage) {
      case HallStage.working:
        await _read(session, always: true);
        if (_plans.isEmpty) _no('wrong_phase', 'No table has a plan yet.');
        row.stage = HallStage.pouring;
        for (final t in _awake) {
          t.engine.tell('The plans are on show. Go to the hall and pour.');
        }
      case HallStage.pouring:
        row.stage = HallStage.scores;
      case HallStage.scores:
        await close(session);
        return;
      default:
        _no('wrong_phase');
    }
    await _save(session);
  }

  Future<void> close(Session session) async {
    row
      ..stage = HallStage.closed
      ..pours = {}
      ..closedAt = DateTime.now();
    Halls._open.remove(row.id);
    await _save(session);
  }

  Future<void> pour(Session session, int me, int table, int value) async {
    final mine = seatOf(me)?.table;
    if (row.stage != HallStage.pouring) _no('wrong_phase');
    if (mine == null) _no('no_seat', 'Only people at the tables pour.');
    if (mine == table) _no('wrong_phase', 'Not for your own plan.');
    if (value < 1 ||
        value > 5 ||
        table < 1 ||
        table > row.sittings.length ||
        _plans[row.sittings[table - 1]] == null) {
      _no('wrong_phase');
    }
    row.pours['$me:$table'] = value;
    await _save(session);
  }

  Future<void> _read(Session session, {bool always = false}) async {
    if (!always && nowMs() - _readMs < 2000) return;
    _readMs = nowMs();
    final rows = await Plan.db.find(
      session,
      where: (t) => t.sittingId.inSet(row.sittings.toSet()),
      orderBy: (t) => t.id,
    );
    final first = <int, Plan>{};
    for (final p in rows) {
      first[p.sittingId] ??= p;
    }
    _plans = first;
  }

  HallView view(int? me) {
    final host = me != null && me == row.hostId;
    final mine = seatOf(me)?.table;
    final shown =
        row.stage == HallStage.pouring || row.stage == HallStage.scores;
    final scores = row.stage == HallStage.scores;
    return HallView(
      id: row.id!,
      code: row.code,
      iHost: host,
      topic: row.topic,
      stage: row.stage,
      count: row.people.length,
      people: [
        for (final p in row.people)
          if (host ||
              row.stage == HallStage.seating ||
              (mine != null && p.table == mine))
            p,
      ],
      myTable: mine,
      message: row.message,
      startsAt: row.startsAt,
      expected: row.expected,
      swapped: row.swapped,
      tables: [
        for (final (i, id) in row.sittings.indexed)
          _tableView(i + 1, id, me, shown: shown, scores: scores),
      ],
    );
  }

  HallPeek _tableView(
    int n,
    int id,
    int? me, {
    required bool shown,
    required bool scores,
  }) {
    final t = Tables.awake(id);
    final plan = _plans[id];
    final pours = [
      for (final e in row.pours.entries)
        if (e.key.endsWith(':$n')) e.value,
    ];
    return HallPeek(
      n: n,
      people: [
        for (final p in row.people)
          if (p.table == n) p.person,
      ],
      phase: t?.s.phase ?? (plan == null ? null : Phase.closed),
      startedMs: t?.s.startedMs,
      endsMs: t?.s.endsMs,
      silent: t == null || t.s.phase != Phase.talk
          ? 0
          : t.engine.seatViews().where((s) => s.turns == 0).length,
      done: plan != null,
      plan: !shown || plan == null
          ? null
          : forEveryone(
              scores
                  ? plan
                  : plan.copyWith(verdict: null, score: null, stars: 0),
              names: false,
            ),
      pours: pours.length,
      warmth: !scores || pours.isEmpty ? null : warmth(pours),
      myPour: row.pours['$me:$n'],
    );
  }

  /// Now, and again whenever something changed. Looks once a second.
  Stream<HallView> watch(Session session, int? me) async* {
    await _read(session, always: true);
    yield view(me);
    yield* Stream<void>.periodic(const Duration(seconds: 1))
        .asyncMap((_) async {
          await _read(session);
          return view(me);
        })
        .distinct((a, b) => jsonEncode(a.toJson()) == jsonEncode(b.toJson()))
        .takeWhile((_) => !closed);
  }

  Future<HallReport> report(Session session) async {
    await _read(session, always: true);
    final plans = [for (final id in row.sittings) _plans[id]];
    final some = plans.whereType<Plan>().toList();
    final chits = [for (final p in some) ...p.chits];
    final scores = [for (final p in some) ?p.score];
    return HallReport(
      people: row.people.length,
      chits: chits.length,
      used: [
        for (final p in some)
          ...p.pieces
              .where((x) => !x.removed)
              .map((x) => x.chitId)
              .nonNulls
              .toSet(),
      ].length,
      spoke: [
        for (final p in some) ...p.people.where((s) => s.turns > 0),
      ].length,
      score: scores.isEmpty
          ? null
          : (scores.reduce((a, b) => a + b) / scores.length).round(),
      even: [
        for (final p in plans)
          p == null ? null : evenness([for (final s in p.people) s.turns]),
      ],
      kinds: {
        for (final k in ChitKind.values)
          k.name: chits.where((c) => c.kind == k).length,
      },
    );
  }
}

/// Every open hall on this server.
class Halls {
  static final _open = <int, LiveHall>{};

  static Future<LiveHall> open(
    Session session,
    Player host,
    TopicCard topic,
    Pace pace, {
    DateTime? startsAt,
    int? expected,
  }) async {
    final mine = await Hall.db.find(
      session,
      where: (t) => t.hostId.equals(host.id!) & t.closedAt.equals(null),
    );
    // Halls nobody closed give their code back after a day.
    final old = DateTime.now().subtract(const Duration(days: 1));
    var open = 0;
    for (final h in mine) {
      if ((h.startsAt ?? h.createdAt).isBefore(old)) {
        await (await _wake(session, h)).close(session);
      } else {
        open++;
      }
    }
    if (open >= 10) {
      throw TableException(
        code: 'limit_reached',
        message: 'Ten halls at a time. Close one first.',
      );
    }
    final row = await Hall.db.insertRow(
      session,
      Hall(
        code: await Tables.freeCode(session),
        hostId: host.id!,
        topic: topic,
        pace: pace,
        stage: HallStage.seating,
        people: [],
        sittings: [],
        pours: {},
        startsAt: startsAt,
        expected: expected,
      ),
    );
    return _open[row.id!] = LiveHall(row);
  }

  static Future<LiveHall?> byCode(Session session, String code) async {
    final row = await Hall.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code) & t.closedAt.equals(null),
    );
    return row == null ? null : _wake(session, row);
  }

  static Future<LiveHall> get(Session session, int id) async {
    if (_open[id] case final h?) return h;
    final row = await Hall.db.findById(session, id);
    if (row == null || row.closedAt != null) {
      throw TableException(
        code: 'table_not_found',
        message: 'That hall is closed.',
      );
    }
    return _wake(session, row);
  }

  /// Brings a hall and its tables back after the server was restarted.
  static Future<LiveHall> _wake(Session session, Hall row) async {
    if (_open[row.id] case final h?) return h;
    final h = _open[row.id!] = LiveHall(row);
    for (final id in row.sittings.where((id) => id != 0)) {
      try {
        await Tables.get(session, id);
      } on TableException {
        continue; // that table is finished
      }
    }
    return h;
  }

  static Future<(LiveHall, int)> host(Session session, int id) async {
    final p = await Tables.player(session);
    final h = await get(session, id);
    if (h.row.hostId != p.id) {
      throw TableException(
        code: 'host_only',
        message: 'Only the host can do that.',
      );
    }
    return (h, p.id!);
  }

  /// A hall for its host, also after it has closed.
  static Future<LiveHall> past(Session session, int id) async {
    final p = await Tables.player(session);
    final row = await Hall.db.findById(session, id);
    if (row == null || row.hostId != p.id) {
      throw TableException(
        code: 'host_only',
        message: 'Only the host can do that.',
      );
    }
    return _open[id] ?? LiveHall(row);
  }

  /// Everything this host has planned or run, the next one first.
  static Future<List<HallEvent>> events(Session session) async {
    final p = await Tables.player(session);
    final rows = await Hall.db.find(
      session,
      where: (t) => t.hostId.equals(p.id!),
      orderBy: (t) => t.id.desc(),
      limit: 50,
    );
    final plans = await Plan.db.find(
      session,
      where: (t) => t.sittingId.inSet({for (final h in rows) ...h.sittings}),
    );
    final all = [
      for (final h in rows)
        if ([
              for (final p in plans)
                if (h.sittings.contains(p.sittingId)) p,
            ]
            case final made)
          HallEvent(
            id: h.id!,
            code: h.code,
            topic: h.topic.text,
            stage: h.stage,
            at: h.startsAt ?? h.createdAt,
            planned: h.startsAt != null,
            people: h.people.isEmpty ? h.expected ?? 0 : h.people.length,
            tables: h.sittings.length,
            plans: made.length,
            worked: made.where((p) => p.worked == 'worked').length,
            score: _mean([for (final p in made) ?p.score]),
          ),
    ];
    int rank(HallEvent e) => e.stage == HallStage.closed ? 1 : 0;
    return all..sort((a, b) {
      final r = rank(a) - rank(b);
      return r != 0
          ? r
          : rank(a) == 0
          ? a.at.compareTo(b.at)
          : b.at.compareTo(a.at);
    });
  }

  static int? _mean(List<int> n) =>
      n.isEmpty ? null : (n.reduce((a, b) => a + b) / n.length).round();

  static Future<(LiveHall, Player)> member(Session session, int id) async {
    final p = await Tables.player(session);
    final h = await get(session, id);
    if (h.row.hostId != p.id && h.seatOf(p.id) == null) {
      throw TableException(
        code: 'no_seat',
        message: 'You have not joined this hall.',
      );
    }
    return (h, p);
  }
}
