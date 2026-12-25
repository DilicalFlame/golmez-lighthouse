import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../care/topic_store.dart';
import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../shop/shop.dart';
import '../table/tables.dart';
import 'public_endpoint.dart' show forEveryone;

/// For the team that runs Golmez. Every call checks the keepers' list here, on
/// the server; the app only asks.
class KeeperEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Never _no(String code, String words) =>
      throw TableException(code: code, message: words);

  static const _me = Care.keeper;
  static const _log = Care.log;

  Future<bool> am(Session session) async {
    final id = (await Tables.player(session)).id!;
    return await Keeper.db.count(
          session,
          where: (t) => t.playerId.equals(id),
        ) >
        0;
  }

  /// The team's own code, kept with the server's other secrets as
  /// `keeperCode`. Without one nobody can become a keeper.
  Future<void> enter(Session session, String code) async {
    final id = (await Tables.player(session)).id!;
    if (Tables.wrongCodes.blocked(id)) _no('limit_reached', 'Wait a minute.');
    final right = session.serverpod.getPassword('keeperCode');
    if (right == null || right.length < 12 || !_same(code.trim(), right)) {
      Tables.wrongCodes.add(id);
      _no('code_not_found', 'That is not the keepers\' code.');
    }
    await Care.needsAccount(session);
    await Keeper.db.insert(session, [
      Keeper(playerId: id),
    ], ignoreConflicts: true);
    await _log(session, id, 'enter', id);
  }

  /// Takes the same time wherever the first difference is.
  static bool _same(String a, String b) {
    var d = a.length ^ b.length;
    for (var i = 0; i < a.length; i++) {
      d |= a.codeUnitAt(i) ^ b.codeUnitAt(i % b.length);
    }
    return d == 0;
  }

  // ------------------------------------------------------------- tonight

  Future<Tonight> tonight(Session session) async {
    await _me(session);
    // The day begins at midnight in India.
    final start = DateTime.parse('${Usage.day(DateTime.now())}T00:00:00+05:30');
    final week = start.subtract(const Duration(days: 7));
    final begun = await Sitting.db.find(
      session,
      where: (t) => t.createdAt > start,
    );
    final plans = await Plan.db.find(
      session,
      where: (t) => t.createdAt > start,
    );
    final before = await Plan.db.count(
      session,
      where: (t) => (t.createdAt > week) & (t.createdAt <= start),
    );
    final hours = List.filled(24, 0);
    for (final s in begun) {
      hours[s.createdAt.difference(start).inHours.clamp(0, 23)]++;
    }
    final times = [
      for (final p in plans)
        if (p.verdict case final v? when !v.standIn) v.millis,
    ];
    final open = await Report.db.find(
      session,
      where: (t) => t.state.equals('open'),
      orderBy: (t) => t.createdAt,
    );
    final live = [
      for (final t in Tables.all)
        if (t.s.phase != Phase.closed) t,
    ];
    return Tonight(
      tables: live.length,
      people: live.fold(0, (n, t) => n + t.engine.people.length),
      plans: plans.length,
      usual: (before / 7).round(),
      owlMillis: times.isEmpty
          ? null
          : times.reduce((a, b) => a + b) ~/ times.length,
      spent: await Usage.spentToday(session),
      limit: await Switches.limit(session),
      hours: hours,
      reports: open.length,
      oldestReport: open.firstOrNull?.createdAt,
      topicsWaiting: await TopicRow.db.count(
        session,
        where: (t) => t.state.equals(TopicState.waiting),
      ),
      plansWaiting: await Plan.db.count(
        session,
        where: (t) => t.waiting.equals(true),
      ),
    );
  }

  // -------------------------------------------------------------- topics

  /// All of them: the ones needing a keeper first, then the most skipped.
  Future<List<TopicRow>> topics(Session session) async {
    await _me(session);
    return TopicStore.all(session);
  }

  /// Adds a topic, takes one back or puts it live. A World topic waits until
  /// two keepers have agreed to it.
  Future<TopicRow> saveTopic(
    Session session,
    TopicCard card,
    TopicState state,
  ) async {
    final me = await _me(session);
    final text = card.text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (text.isEmpty || text.length > 140) {
      _no('limit_reached', 'A topic has 1 to 140 letters.');
    }
    var row = await TopicStore.find(session, text);
    if (row == null) {
      Tables.aiCalls.use(me);
      await StopList.check(session, text);
      row = TopicRow(
        text: text,
        card: TopicCard(
          text: text,
          size: card.size,
          affected: ['Us'],
          done: 'A stranger could follow the plan and be finished.',
        ),
        state: TopicState.waiting,
        approvals: [],
      );
    }
    if (state != TopicState.live) {
      row
        ..state = state
        ..approvals = [];
    } else if (row.state != TopicState.live) {
      row.approvals = {...row.approvals, me}.toList();
      final needs = row.card.size == TopicSize.world ? 2 : 1;
      row.state = row.approvals.length >= needs
          ? TopicState.live
          : TopicState.waiting;
    }
    row = await TopicStore.save(session, row);
    await TopicStore.load(session);
    await _log(session, me, 'topic ${state.name}', row.id!);
    return row;
  }

  /// World plans all their authors want to show. Somebody reads them first.
  Future<List<Plan>> plansWaiting(Session session) async {
    await _me(session);
    return [
      for (final p in await Plan.db.find(
        session,
        where: (t) => t.waiting.equals(true),
        orderBy: (t) => t.id,
        limit: 50,
      ))
        forEveryone(p, names: false),
    ];
  }

  Future<void> clearPlan(Session session, int planId, bool yes) async {
    final me = await _me(session);
    await session.db.transaction((tx) async {
      final p = await Plan.db.findById(
        session,
        planId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (p == null || !p.waiting) _no('nothing', 'It is not waiting.');
      await Plan.db.updateRow(
        session,
        yes
            ? p.copyWith(
                waiting: false,
                cleared: true,
                shown: true,
                shownAt: DateTime.now(),
              )
            : p.copyWith(waiting: false, consents: []),
        transaction: tx,
      );
    });
    await _log(session, me, yes ? 'plan shown' : 'plan refused', planId);
  }

  // ------------------------------------------------------------- reports

  static const _harm = {
    'Hateful words': 4,
    'Shared private details': 3,
    'Attacked a person': 2,
  };

  /// Without names, the worst first and then the oldest.
  Future<List<ReportRow>> reports(Session session) async {
    await _me(session);
    final open = await Report.db.find(
      session,
      where: (t) => t.state.equals('open'),
      orderBy: (t) => t.createdAt,
      limit: 200,
    );
    return [
      for (final r in open)
        ReportRow(
          id: r.id!,
          sittingId: r.sittingId,
          reason: r.reason,
          note: r.note,
          excerpt: r.excerpt,
          about: r.targetId != null,
          harm: _harm[r.reason] ?? 1,
          at: r.createdAt,
          closing: r.closeBy != null,
        ),
    ]..sort((a, b) {
      final d = b.harm - a.harm;
      return d != 0 ? d : a.at.compareTo(b.at);
    });
  }

  Future<Report> _report(Session session, int id) async {
    final r = await Report.db.findById(session, id);
    return r == null || r.state != 'open'
        ? _no('nothing', 'That report has been answered.')
        : r;
  }

  /// The names, for a keeper who says why. The reason is kept.
  Future<String> who(Session session, int reportId, String reason) async {
    final me = await _me(session);
    if (reason.trim().length < 5) _no('empty', 'Say why you need the names.');
    final r = await _report(session, reportId);
    await _log(
      session,
      me,
      'names',
      reportId,
      reason.length > 200 ? reason.substring(0, 200) : reason,
    );
    Future<String> name(int? id) async => id == null
        ? 'nobody in particular'
        : (await Player.db.findById(session, id))?.nickname ??
              'a deleted account';
    return 'About ${await name(r.targetId)}, '
        'reported by ${await name(r.reporterId)}';
  }

  /// `none`, `warn`, `rest` for seven days, or `close`, which takes a second
  /// keeper. True when the report is finished.
  Future<bool> decide(Session session, int reportId, String action) async {
    final me = await _me(session);
    final r = await _report(session, reportId);
    if (me == r.targetId) _no('keepers_only', 'This report is about you.');
    if (!const {'none', 'warn', 'rest', 'close'}.contains(action)) {
      _no('wrong_phase', 'Not now.');
    }
    final p = r.targetId == null
        ? null
        : await Player.db.findById(session, r.targetId!);
    if (p == null && action != 'none') {
      _no('nothing', 'There is nobody to warn. Choose No action.');
    }
    await _log(session, me, action, reportId);
    if (action == 'close' && (r.closeBy == null || r.closeBy == me)) {
      await Report.db.updateRow(session, r.copyWith(closeBy: me));
      return false;
    }
    if (action == 'warn') {
      await Player.db.updateRow(
        session,
        p!.copyWith(
          warning:
              'A person read a report about you: ${r.reason.toLowerCase()}. '
              'Go hard on the idea, easy on the person.',
        ),
      );
    }
    if (action == 'rest' || action == 'close') {
      await Player.db.updateRow(
        session,
        p!.copyWith(
          restUntil: action == 'close'
              ? DateTime.utc(9999)
              : DateTime.now().add(const Duration(days: 7)),
        ),
      );
      for (final t in [...Tables.all]) {
        if (t.engine.isHere(p.id)) t.engine.leave(p.id!);
      }
    }
    await Report.db.updateRow(session, r.copyWith(state: action));
    return true;
  }

  // --------------------------------------------------- costs and switches

  /// The last thirty days, the newest first.
  Future<CostView> costs(Session session) async {
    await _me(session);
    final days = await UsageDay.db.find(
      session,
      orderBy: (t) => t.day.desc(),
      limit: 30,
    );
    int sum(int Function(UsageDay) f) => days.fold(0, (n, d) => n + f(d));
    return CostView(
      days: days,
      sittings: await Plan.db.count(
        session,
        where: (t) =>
            t.createdAt > DateTime.now().subtract(const Duration(days: 30)),
      ),
      speech: Usage.speech(sum((d) => d.seconds)),
      owl: Usage.owl(sum((d) => d.readings)),
      limit: await Switches.limit(session),
    );
  }

  Future<void> setLimit(Session session, int rupees) async {
    final me = await _me(session);
    if (rupees < 0 || rupees > 100000) {
      _no('limit_reached', 'Between 0 and 1,00,000 rupees.');
    }
    await Switches.setLimit(session, rupees * 100);
    await _log(session, me, 'limit', rupees);
  }

  static const _keys = [Switches.voice, Switches.openTables, Switches.passes];

  Future<Map<String, bool>> switches(Session session) async {
    await _me(session);
    return {for (final k in _keys) k: await Switches.isOn(session, k)};
  }

  Future<void> setSwitch(Session session, String key, bool on) async {
    final me = await _me(session);
    if (!_keys.contains(key)) _no('wrong_phase', 'There is no such switch.');
    await Switches.set(session, key, on);
    await _log(session, me, '$key ${on ? 'on' : 'off'}', key);
  }

  // ---------------------------------------------------------------- gifts

  Future<List<GiftCode>> gifts(Session session) async {
    await _me(session);
    return GiftCode.db.find(session, orderBy: (t) => t.id.desc(), limit: 50);
  }

  /// A code that opens [sku] for the first [people] who type it.
  Future<GiftCode> makeGift(Session session, String sku, int people) async {
    final me = await _me(session);
    if (!catalog.any((i) => i.sku == sku) || people < 1 || people > 1000) {
      _no('limit_reached', 'For 1 to 1000 people.');
    }
    const letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    final g = await GiftCode.db.insertRow(
      session,
      GiftCode(
        code: [
          for (var i = 0; i < 10; i++) letters[r.nextInt(letters.length)],
        ].join(),
        sku: sku,
        left: people,
      ),
    );
    await _log(session, me, 'gift $sku', g.id!);
    return g;
  }

  // ----------------------------------------------------------- judge lab

  /// Plans their authors have made public, to mark and compare with the owl.
  Future<List<LabPlan>> lab(Session session) async {
    final me = await _me(session);
    final plans = await Plan.db.find(
      session,
      where: (t) => t.shown.equals(true) & t.score.notEquals(null),
      orderBy: (t) => t.id.desc(),
      limit: 60,
    );
    final marks = await PlanMark.db.find(
      session,
      where: (t) => t.planId.inSet({for (final p in plans) p.id!}),
    );
    return [
      for (final p in plans)
        if ([
              for (final m in marks)
                if (m.planId == p.id) m,
            ]
            case final said)
          LabPlan(
            planId: p.id!,
            topic: p.topic.text,
            asText: p.asText,
            owl: p.score!,
            people: said.isEmpty
                ? null
                : (said.fold(0, (n, m) => n + m.score) / said.length).round(),
            mine: said.where((m) => m.keeperId == me).firstOrNull?.score,
          ),
    ];
  }

  Future<Plan> _public(Session session, int planId) async {
    final p = await Plan.db.findById(session, planId);
    return p == null || !p.shown
        ? _no('plan_not_found', 'That plan is not public.')
        : p;
  }

  Future<void> mark(Session session, int planId, int score) async {
    final me = await _me(session);
    await _public(session, planId);
    if (score < 0 || score > 100) _no('limit_reached', 'From 0 to 100.');
    await session.db.transaction((tx) async {
      await PlanMark.db.deleteWhere(
        session,
        where: (t) => t.planId.equals(planId) & t.keeperId.equals(me),
        transaction: tx,
      );
      await PlanMark.db.insertRow(
        session,
        PlanMark(planId: planId, keeperId: me, score: score),
        transaction: tx,
      );
    });
  }

  /// The owl reads a plan once more. The plan keeps its first score.
  Future<int> readAgain(Session session, int planId) async {
    final me = await _me(session);
    final p = await _public(session, planId);
    Tables.aiCalls.use(me);
    try {
      return (await LiveTable.judge((
        topic: p.topic,
        shape: p.shape,
        pieces: p.pieces,
        agreedByAll: p.agreedByAll,
      ))).score;
    } catch (e) {
      session.log('Lab reading failed: $e', level: LogLevel.warning);
      _no('helper_unavailable', 'The owl is asleep. Try again later.');
    }
  }
}
