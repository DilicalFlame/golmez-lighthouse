import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../care/care.dart';
import '../care/words.dart';
import '../generated/protocol.dart';
import '../owl/groq.dart';
import '../owl/owl_service.dart';
import '../owl/scribe.dart';
import '../plan/to_text.dart';
import '../safety/stop_list.dart';
import 'table_engine.dart';

int nowMs() => DateTime.now().millisecondsSinceEpoch;

/// So many tries for each person in a stretch of time.
class Limiter {
  Limiter(this.most, this.per);
  final int most;
  final Duration per;
  final _seen = <int, List<int>>{};

  bool blocked(int who) {
    final since = nowMs() - per.inMilliseconds;
    return (_seen[who] ?? const []).where((t) => t > since).length >= most;
  }

  void add(int who) {
    if (_seen.length > 10000) _seen.clear();
    final since = nowMs() - per.inMilliseconds;
    (_seen[who] ??= [])
      ..removeWhere((t) => t <= since)
      ..add(nowMs());
  }

  void use(int who) {
    if (blocked(who)) {
      throw TableException(
        code: 'limit_reached',
        message: 'Slow down for a minute.',
      );
    }
    add(who);
  }
}

/// A table that is open now: its engine, its clock and everyone who listens.
class LiveTable {
  LiveTable(TableState state) {
    engine = TableEngine(
      state,
      now: nowMs,
      judge: (c) => judge(c, language: s.owlLanguage),
      judgeDebate: (t, d) => _judgeDebate(t, d, s.owlLanguage),
      scribe: _scribe,
      onChange: _changed,
      onPlan: _savePlan,
    );
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) => _tick());
  }

  late final TableEngine engine;
  late final Timer _timer;
  final _bell = StreamController<TableEvent>.broadcast();
  final _links = <int, int>{};
  Timer? _save;
  Future<void> _saving = Future.value();
  int _lastSeen = nowMs();

  TableState get s => engine.s;

  static Future<Verdict> judge(JudgeCase c, {String? language}) async {
    if (!Groq.available) return OwlService.standIn().judge(c);
    final v = await OwlService(
      takesSides: StopList.takesSides,
      language: language,
    ).judge(c);
    Serverpod.instance
        .withSession((s) => Usage.add(s, readings: v.readings))
        .ignore(); // a lost count must not lose the verdict
    return v;
  }

  static Future<(int, int, String)> _judgeDebate(
    TopicCard t,
    Debate d,
    String? language,
  ) => Groq.available
      ? judgeDebate(
          t,
          d,
          takesSides: StopList.takesSides,
          language: language,
        )
      : Future.error('no key');

  static Future<(ChitKind, String)?> _scribe(String topic, String words) async {
    if (!Groq.available) throw StateError('no key');
    final chit = await writeChit(topic, words);
    if (chit != null) {
      await Serverpod.instance.withSession((s) => StopList.check(s, chit.$2));
    }
    return chit;
  }

  void _tick() {
    engine.tick();
    if (_links.isNotEmpty) _lastSeen = nowMs();
    if (nowMs() - _lastSeen > 10 * 60000) unawaited(Tables.close(this));
  }

  void _changed() {
    _bell.add(TableEvent(seq: s.seq, serverMs: nowMs()));
    _save ??= Timer(const Duration(seconds: 1), () {
      _save = null;
      save();
    });
  }

  void say(TableEvent e) => _bell.add(e);

  Future<void> save({bool closed = false}) => _saving = _saving.then((_) async {
    try {
      await Serverpod.instance.withSession((session) async {
        final row = await Sitting.db.findById(session, s.sittingId);
        if (row == null) return;
        final over = closed || s.phase == Phase.closed;
        await Sitting.db.updateRow(
          session,
          row.copyWith(
            hostId: s.hostId,
            phase: over ? Phase.closed : s.phase,
            snapshot: over ? null : jsonEncode(s.toJson()),
            updatedAt: DateTime.now(),
            closedAt: over ? DateTime.now() : null,
          ),
        );
      });
    } catch (_) {
      // withSession has logged it. The table goes on; the next change saves again.
    }
  });

  void _savePlan() {
    final plan = Plan(
      id: s.savedPlanId,
      sittingId: s.sittingId,
      title:
          s.pieces.where((p) => p.kind == PieceKind.title).firstOrNull?.text ??
          'Our plan',
      topic: s.topic!,
      shape: s.shape ?? PlanShape.flowchart,
      pieces: [
        for (final p in s.pieces)
          if (!p.removed) p.copyWith(),
      ],
      chits: [for (final c in s.chits) c.copyWith()],
      people: engine.seatViews(),
      points: s.points,
      asText: planToText(s.shape, s.pieces),
      sealed: s.sealed,
      agreedByAll: s.agreedByAll,
      verdict: s.verdict,
      score: s.verdict?.score,
      stars: s.verdict?.stars ?? 0,
      remakeOf: s.fix?.planId,
    );
    final round = s.round;
    final had = _planOfRound[round];
    _saving = _saving.then((_) async {
      try {
        await Serverpod.instance.withSession((session) async {
          await session.db.transaction((tx) async {
            final id = had?.id ?? _planOfRound[round]?.id ?? plan.id;
            final old = id == null
                ? null
                : await Plan.db.findById(session, id, transaction: tx);
            // Some people do not want their words kept.
            final quiet = {
              for (final p in await Player.db.find(
                session,
                where: (t) =>
                    t.id.inSet({for (final c in plan.chits) ?c.authorId}) &
                    t.keepWords.equals(false),
                transaction: tx,
              ))
                p.id!,
            };
            plan.chits = Words.without(plan, quiet).chits;
            final Plan saved;
            if (old == null) {
              saved = await Plan.db.insertRow(
                session,
                plan..id = null,
                transaction: tx,
              );
              await PlanMember.db.insert(session, [
                for (final p in plan.people)
                  PlanMember(planId: saved.id!, playerId: p.playerId),
              ], transaction: tx);
            } else {
              saved = await Plan.db.updateRow(
                session,
                plan.copyWith(
                  id: old.id,
                  createdAt: old.createdAt,
                  worked: old.worked,
                  consents: old.consents,
                  shown: old.shown,
                  hideNames: old.hideNames,
                  shownAt: old.shownAt,
                  waiting: old.waiting,
                  cleared: old.cleared,
                ),
                transaction: tx,
              );
            }
            _planOfRound[round] = saved;
            // Stars are handed out once, when the verdict first arrives.
            if (saved.stars > 0 && old?.verdict == null) {
              final all = await Player.db.find(
                session,
                where: (t) =>
                    t.id.inSet({for (final p in saved.people) p.playerId}),
                transaction: tx,
              );
              await Player.db.update(session, [
                for (final p in all) p.copyWith(stars: p.stars + saved.stars),
              ], transaction: tx);
            }
          });
        });
        if (s.round == round && s.savedPlanId == null) {
          s
            ..savedPlanId = _planOfRound[round]?.id
            ..seq += 1;
          _changed();
        }
      } catch (_) {
        // Logged by withSession. The plan is still in the snapshot.
      }
    });
  }

  final _planOfRound = <int, Plan>{};

  /// A view now, then another after every change. [me] is null for a screen.
  // A controller and not async*: a generator that waits for the next event
  // only notices a lost phone when that event comes.
  Stream<TableEvent> watch(int? me) {
    final out = StreamController<TableEvent>();
    StreamSubscription<TableEvent>? sub;
    var seq = -1;
    void show() {
      // Several changes may have piled up; one view covers them all.
      seq = s.seq;
      out.add(TableEvent(seq: seq, serverMs: nowMs(), view: engine.view(me)));
    }

    out.onListen = () {
      sub = _bell.stream.listen((e) {
        if (out.isClosed) return;
        if (e.hand != null || e.caption != null) {
          if (me == null || e.hand?.playerId != me) out.add(e);
        } else if (e.seq > seq) {
          show();
        }
        if (me != null && !engine.isHere(me)) out.close();
      }, onDone: out.close);
      if (me != null) {
        _links[me] = (_links[me] ?? 0) + 1;
        engine.setOnline(me, true);
      }
      show();
    };
    out.onCancel = () async {
      await sub?.cancel();
      if (me == null) return;
      final n = (_links[me] ?? 1) - 1;
      if (n > 0) {
        _links[me] = n;
      } else {
        _links.remove(me);
        engine.setOnline(me, false);
      }
    };
    return out.stream;
  }

  Future<void> dispose() async {
    _timer.cancel();
    _save?.cancel();
    await _bell.close();
  }
}

/// Every open table on this server.
// ponytail: tables live in one server's memory. More than one server needs
// sticky routing by table code, then Redis for the events.
class Tables {
  static final _open = <int, LiveTable>{};
  static final _waking = <int, Future<LiveTable?>>{};
  static final wrongCodes = Limiter(5, const Duration(minutes: 1));
  static final aiCalls = Limiter(12, const Duration(minutes: 1));
  static final _random = Random.secure();

  static Future<Player> player(Session session) async {
    final id = session.authenticated?.authUserId;
    final p = id == null
        ? null
        : await Player.db.findFirstRow(
            session,
            where: (t) => t.authUserId.equals(id),
          );
    return p ??
        (throw TableException(
          code: 'no_player',
          message: 'Pick a seat first.',
        ));
  }

  /// Four digits no open table and no open hall is using.
  static Future<String> freeCode(Session session) async {
    for (var i = 0; i < 50; i++) {
      final c = '${1000 + _random.nextInt(9000)}';
      if (_open.values.any((t) => t.s.code == c)) continue;
      final used =
          await Sitting.db.count(
            session,
            where: (t) => t.code.equals(c) & t.closedAt.equals(null),
          ) +
          await Hall.db.count(
            session,
            where: (t) => t.code.equals(c) & t.closedAt.equals(null),
          );
      if (used == 0) return c;
    }
    throw TableException(
      code: 'limit_reached',
      message: 'The terrace is full.',
    );
  }

  /// Open tables that called one of these circles.
  static Iterable<LiveTable> calling(Set<int> circles) => _open.values.where(
    (t) =>
        t.s.phase == Phase.lobby && (t.s.circles ?? []).any(circles.contains),
  );

  /// A table that is awake now, without waiting.
  static LiveTable? awake(int sittingId) => _open[sittingId];

  static Future<LiveTable> open(
    Session session,
    Player host,
    Rules rules,
  ) async {
    final code = await freeCode(session);
    final row = await Sitting.db.insertRow(
      session,
      Sitting(code: code, hostId: host.id!, phase: Phase.lobby),
    );
    final t = LiveTable(
      TableEngine.fresh(
        sittingId: row.id!,
        code: code,
        hostId: host.id!,
        rules: rules,
        now: nowMs(),
      ),
    );
    _open[row.id!] = t;
    t.s
      ..look = host.look
      ..cup = host.cup
      ..owlLanguage = host.owlLanguage;
    t.engine.join(host);
    return t;
  }

  static Future<LiveTable?> _find(Session session, int id) {
    final t = _open[id];
    if (t != null) return Future.value(t);
    return _waking[id] ??= _wake(session, id).whenComplete(() {
      _waking.remove(id);
    });
  }

  /// Brings a table back after the server was restarted.
  static Future<LiveTable?> _wake(Session session, int id) async {
    final row = await Sitting.db.findById(session, id);
    if (row?.snapshot == null || row!.closedAt != null) return null;
    final state = TableState.fromJson(
      jsonDecode(row.snapshot!) as Map<String, dynamic>,
    );
    final t = LiveTable(state);
    t.engine.wake(row.updatedAt.millisecondsSinceEpoch);
    return _open[id] = t;
  }

  static Future<LiveTable> byCode(Session session, int me, String code) async {
    if (wrongCodes.blocked(me)) {
      throw TableException(
        code: 'limit_reached',
        message: 'Too many wrong codes. Wait a minute.',
      );
    }
    var t = _open.values
        .where((t) => t.s.code == code && t.s.phase != Phase.closed)
        .firstOrNull;
    if (t == null) {
      final row = await Sitting.db.findFirstRow(
        session,
        where: (t) => t.code.equals(code) & t.closedAt.equals(null),
      );
      if (row != null) t = await _find(session, row.id!);
    }
    if (t == null) {
      wrongCodes.add(me);
      throw TableException(
        code: 'table_not_found',
        message: 'No table has that code.',
      );
    }
    return t;
  }

  static Future<LiveTable> get(Session session, int sittingId) async =>
      await _find(session, sittingId) ??
      (throw TableException(
        code: 'table_not_found',
        message: 'That table is closed.',
      ));

  static Iterable<LiveTable> get all => _open.values;

  /// Refuses two people one of whom has blocked the other.
  static Future<void> meet(Session session, int me, LiveTable t) async {
    if (t.engine.isHere(me)) return;
    if ((await Care.apart(session, me)).any(t.engine.people.contains)) {
      throw TableException(
        code: 'table_not_found',
        message: 'You cannot sit at that table.',
      );
    }
  }

  /// Like [seat], but standing near the table is enough.
  static Future<(LiveTable, int)> here(Session session, int sittingId) async {
    final p = await player(session);
    final t = await get(session, sittingId);
    if (!t.engine.isHere(p.id)) {
      throw TableException(
        code: 'no_seat',
        message: 'You are not at this table.',
      );
    }
    return (t, p.id!);
  }

  /// The table and the person's id, if that person has a chair there.
  static Future<(LiveTable, int)> seat(Session session, int sittingId) async {
    final p = await player(session);
    final t = await get(session, sittingId);
    if (t.engine.seatOf(p.id) == null) {
      throw TableException(
        code: 'no_seat',
        message: 'You have no chair at this table.',
      );
    }
    return (t, p.id!);
  }

  static Future<void> close(LiveTable t) async {
    if (_open.remove(t.s.sittingId) == null) return;
    await t.save(closed: true);
    await t.dispose();
  }
}
