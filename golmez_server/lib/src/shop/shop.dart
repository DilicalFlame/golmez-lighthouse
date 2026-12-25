import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';
import '../table/tables.dart';
import 'paid_decks.dart';

const pass = 'pass', campus = 'campus';

typedef _Item = ({String sku, String name, int price, List<String> what});

final List<_Item> catalog = [
  (
    sku: pass,
    name: 'Host pass',
    price: 199,
    what: [
      'Clear captions, 12 sittings',
      'Deep tables, up to 47 minutes',
      'Every topic deck',
      'Halls of up to four tables',
    ],
  ),
  (
    sku: campus,
    name: 'Campus kit',
    price: 2499,
    what: ['The host desk', 'Six halls of any size', 'A report for each'],
  ),
  for (final d in paidDecks.entries)
    (
      sku: 'deck:${d.key}',
      name: d.value.name,
      price: 49,
      what: ['${d.value.cards.length} topics'],
    ),
  for (final (id, name) in const [
    ('night', 'Night jamun'),
    ('marble', 'Marble'),
    ('brass', 'Brass'),
  ])
    (sku: 'look:$id', name: name, price: 79, what: ['Never changes a score']),
];

/// What people own. Everything opens with a code for now.
// ponytail: no Google Play purchases yet. They need the app in the store and a
// service account; then `verify(sku, token)` checks with Google and calls
// [give], the same as a gift code does.
class Shop {
  static Future<List<Entitlement>> _mine(Session session, int me) async {
    final now = DateTime.now();
    return [
      for (final e in await Entitlement.db.find(
        session,
        where: (t) => t.playerId.equals(me),
        orderBy: (t) => t.id,
      ))
        if (e.endsAt == null || e.endsAt!.isAfter(now)) e,
    ];
  }

  static Future<List<ShopItem>> list(Session session, int me) async {
    final mine = await _mine(session, me);
    final hosts = mine.any((e) => e.sku == pass);
    return [
      for (final i in catalog)
        if (mine.where((e) => e.sku == i.sku).lastOrNull case final e)
          ShopItem(
            sku: i.sku,
            name: i.name,
            price: i.price,
            what: i.what,
            owned: e != null || (hosts && i.sku.startsWith('deck:')),
            endsAt: e?.endsAt,
            left: mine
                .where((x) => x.sku == i.sku && x.left != null)
                .fold<int?>(null, (n, x) => (n ?? 0) + x.left!),
          ),
    ];
  }

  static Future<bool> owns(Session session, int me, String sku) async =>
      (await list(session, me)).any((i) => i.sku == sku && i.owned);

  /// Takes one of the sittings or halls that are left. False when none is.
  static Future<bool> use(Session session, int me, String sku) =>
      session.db.transaction((tx) async {
        final now = DateTime.now();
        final rows = await Entitlement.db.find(
          session,
          where: (t) =>
              t.playerId.equals(me) & t.sku.equals(sku) & (t.left > 0),
          orderBy: (t) => t.id,
          transaction: tx,
          lockMode: LockMode.forUpdate,
        );
        final e = rows
            .where((e) => e.endsAt == null || e.endsAt!.isAfter(now))
            .firstOrNull;
        if (e == null) return false;
        await Entitlement.db.updateRow(
          session,
          e.copyWith(left: e.left! - 1),
          transaction: tx,
        );
        return true;
      });

  static Future<void> redeem(Session session, int me, String code) =>
      session.db.transaction((tx) async {
        final gift = await GiftCode.db.findFirstRow(
          session,
          where: (t) => t.code.equals(code),
          transaction: tx,
          lockMode: LockMode.forUpdate,
        );
        Never no(String words) =>
            throw TableException(code: 'code_not_found', message: words);
        if (gift == null) no('That code opens nothing.');
        final had = await Entitlement.db.count(
          session,
          where: (t) => t.playerId.equals(me) & t.code.equals(code),
          transaction: tx,
        );
        if (had > 0) no('You have used that code already.');
        if (gift.left < 1) no('That code has been used up.');
        await GiftCode.db.updateRow(
          session,
          gift.copyWith(left: gift.left - 1),
          transaction: tx,
        );
        await give(session, me, gift.sku, code, tx);
      });

  static Future<void> give(
    Session session,
    int me,
    String sku,
    String from,
    Transaction tx,
  ) => Entitlement.db.insertRow(
    session,
    Entitlement(
      playerId: me,
      sku: sku,
      code: from,
      endsAt: sku == pass ? DateTime.now().add(const Duration(days: 30)) : null,
      left: switch (sku) {
        pass => 12,
        campus => 6,
        _ => null,
      },
    ),
    transaction: tx,
  );

  /// While passes are switched on, Deep tables belong to the host's pass.
  static Future<void> mayOpen(Session session, int me, Rules rules) async {
    if (rules.pace != Pace.deep ||
        !await Switches.isOn(session, Switches.passes)) {
      return;
    }
    if (!await owns(session, me, pass)) {
      throw TableException(
        code: 'needs_pass',
        message: 'Deep tables come with the Host pass. Look under Decks.',
      );
    }
  }

  /// A hall takes one from the campus kit, or fits into the pass.
  static Future<void> maySeat(Session session, int me, int tables) async {
    if (!await Switches.isOn(session, Switches.passes)) return;
    if (tables <= 4 && await owns(session, me, pass)) return;
    if (await use(session, me, campus)) return;
    throw TableException(
      code: 'needs_pass',
      message: tables <= 4
          ? 'Halls come with the Host pass. Look under Decks.'
          : 'More than four tables need a Campus kit. Look under Decks.',
    );
  }

  /// Clear captions go on when the nightly limit has been reached. One of the
  /// pass's twelve sittings is used when the table starts.
  static Future<void> started(Session session, LiveTable t) async {
    if (!t.s.clear && await use(session, t.s.hostId, pass)) t.s.clear = true;
  }
}
