import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import '../table/tables.dart';

/// Things keepers turn on and off without a new version.
class Switches {
  static const voice = 'voice', prices = 'prices', openTables = 'openTables';
  static const _limit = 'limitPaise';

  static Map<String, String>? _values;

  static Future<Map<String, String>> _read(Session session) async =>
      _values ??= {
        for (final s in await FeatureSwitch.db.find(session)) s.key: s.value,
      };

  static Future<bool> isOn(Session session, String key) async =>
      switch ((await _read(session))[key]) {
        final v? => v == 'on',
        // Strangers meet only when somebody has decided to look after them.
        null => switch (key) {
          voice => true,
          // While building, the practice shop is open too.
          openTables || prices =>
            session.serverpod.runMode == ServerpodRunMode.development ||
                session.serverpod.runMode == ServerpodRunMode.test,
          _ => false,
        },
      };

  /// What one night of speech and judging may cost, in paise.
  static Future<int> limit(Session session) async =>
      int.tryParse((await _read(session))[_limit] ?? '') ?? 150000;

  static Future<void> setLimit(Session session, int paise) =>
      _set(session, _limit, '$paise');

  static Future<void> set(Session session, String key, bool on) =>
      _set(session, key, on ? 'on' : 'off');

  static Future<void> _set(Session session, String key, String value) async {
    final old = await FeatureSwitch.db.findFirstRow(
      session,
      where: (t) => t.key.equals(key),
    );
    old == null
        ? await FeatureSwitch.db.insertRow(
            session,
            FeatureSwitch(key: key, value: value),
          )
        : await FeatureSwitch.db.updateRow(session, old.copyWith(value: value));
    _values = null;
  }
}

/// What speech and the owl cost. The prices are the spec's assumptions: ₹1.50
/// for a minute heard, ₹0.09 for one reading of a plan.
class Usage {
  static int speech(int seconds) => (seconds * 2.5).round();
  static int owl(int readings) => readings * 9;

  static String day(DateTime t) => t
      .toUtc()
      .add(const Duration(hours: 5, minutes: 30))
      .toIso8601String()
      .substring(0, 10);

  static Future<void> add(
    Session session, {
    int seconds = 0,
    int readings = 0,
  }) => session.db.unsafeExecute(
    'INSERT INTO usage_day (day, seconds, readings) VALUES (@d, @s, @r) '
    'ON CONFLICT (day) DO UPDATE SET '
    'seconds = usage_day.seconds + EXCLUDED.seconds, '
    'readings = usage_day.readings + EXCLUDED.readings',
    parameters: QueryParameters.named({
      'd': day(DateTime.now()),
      's': seconds,
      'r': readings,
    }),
  );

  static Future<int> spentToday(Session session) async {
    final u = await UsageDay.db.findFirstRow(
      session,
      where: (t) => t.day.equals(day(DateTime.now())),
    );
    return u == null ? 0 : speech(u.seconds) + owl(u.readings);
  }

  /// May this table's voices be turned into words now?
  static Future<bool> mayHear(Session session) async =>
      await Switches.isOn(session, Switches.voice) &&
      await spentToday(session) < await Switches.limit(session);
}

/// Who may sit, and with whom.
class Care {
  /// The person, unless a keeper has sent them away for a while.
  static Future<Player> sitter(Session session) async {
    final p = await Tables.player(session);
    final until = p.restUntil;
    if (until != null && until.isAfter(DateTime.now())) {
      throw TableException(
        code: 'resting',
        message: until.year > 9000
            ? 'This account is closed because of how it treated others.'
            : 'You are resting until ${Usage.day(until)} because of a report. '
                  'Your plans are still here.',
      );
    }
    return p;
  }

  /// The caller, if they are on the keepers' list.
  static Future<int> keeper(Session session) async {
    final id = (await Tables.player(session)).id!;
    final k = await Keeper.db.findFirstRow(
      session,
      where: (t) => t.playerId.equals(id),
    );
    return k == null
        ? throw TableException(
            code: 'keepers_only',
            message: 'This page is for keepers.',
          )
        : id;
  }

  /// Everything a keeper does is written down.
  static Future<void> log(
    Session session,
    int me,
    String action,
    Object ref, [
    String? reason,
  ]) => KeeperLog.db.insertRow(
    session,
    KeeperLog(keeperId: me, action: action, ref: '$ref', reason: reason),
  );

  /// Tables with strangers need somebody we can write to.
  static Future<void> needsAccount(Session session) async {
    if (session.serverpod.runMode != ServerpodRunMode.production) return;
    if (!await AuthServices.instance.emailIdp.hasAccount(session)) {
      throw TableException(
        code: 'needs_account',
        message: 'Sign in with your email first. Look under You.',
      );
    }
  }

  /// People who shall never sit with [me], whoever asked for that.
  static Future<Set<int>> apart(Session session, int me) async => {
    for (final b in await PlayerBlock.db.find(
      session,
      where: (t) => t.playerId.equals(me) | t.blockedId.equals(me),
    ))
      b.playerId == me ? b.blockedId : b.playerId,
  };
}
