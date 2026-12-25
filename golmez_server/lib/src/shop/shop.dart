import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../care/care.dart';
import '../generated/protocol.dart';

/// One night with up to four tables; one day for a class; one for a fest.
const house = 'house', group = 'class', fest = 'fest';

typedef CatalogItem = ({String sku, String name, int price});

/// Everything money can buy. Looks are bought once and change no score, no
/// clock and no owl. Topics, lengths, kinds, captions and chairs to sit on are
/// not here and never will be.
final List<CatalogItem> catalog = [
  for (final (kind, price, all) in const [
    (
      'place',
      99,
      {
        'stall': 'Chai stall',
        'train': 'Night train',
        'rain': 'Monsoon balcony',
        'books': 'Old library',
        'court': 'Courtyard',
      },
    ),
    (
      'chair',
      49,
      {
        'wedding': 'Wedding chair',
        'mooda': 'Cane mooda',
        'school': 'School chair',
        'bean': 'Bean bag',
        'arm': 'Armchair',
      },
    ),
    (
      'cup',
      29,
      {
        'kulhad': 'Kulhad',
        'steel': 'Steel tumbler',
        'enamel': 'Enamel mug',
        'coconut': 'Coconut',
      },
    ),
  ])
    for (final e in all.entries)
      (sku: '$kind:${e.key}', name: e.value, price: price),
  (sku: house, name: 'Open house', price: 49),
  (sku: group, name: 'A class or club', price: 499),
  (sku: fest, name: 'A fest', price: 1499),
];

/// What everybody has from the first evening.
const free = {'place:roof', 'chair:stool', 'cup:glass'};

bool isLook(String sku) => sku.contains(':');

/// Six in the morning in India, after [now].
DateTime houseEnds(DateTime now) {
  const india = Duration(hours: 5, minutes: 30);
  final t = now.toUtc().add(india);
  final six = DateTime.utc(t.year, t.month, t.day, 6);
  return (t.isBefore(six) ? six : six.add(const Duration(days: 1))).subtract(
    india,
  );
}

/// What people own. In a real shop everything opens with a code for now.
// ponytail: no Google Play purchases yet. They need the app in the store and a
// service account; then `verify(sku, token)` checks with Google and calls
// [give], the same as a gift code does.
class Shop {
  /// On the computer the app is built on, buying is practice and moves no
  /// money.
  static bool practice(Session session) => const {
    ServerpodRunMode.development,
    ServerpodRunMode.test,
  }.contains(session.serverpod.runMode);

  static Never _no(String code, String words) =>
      throw TableException(code: code, message: words);

  static CatalogItem item(String sku) =>
      catalog.where((i) => i.sku == sku).firstOrNull ??
      _no('empty', 'There is no such thing here.');

  static Future<List<Entitlement>> _mine(Session session, int me) =>
      Entitlement.db.find(
        session,
        where: (t) => t.playerId.equals(me),
        orderBy: (t) => t.id,
      );

  static Future<List<ShopItem>> list(Session session, int me) async {
    final now = DateTime.now();
    final mine = [
      for (final e in await _mine(session, me))
        if ((e.endsAt == null || e.endsAt!.isAfter(now)) && e.left != 0) e,
    ];
    return [
      for (final i in catalog)
        if (mine.where((e) => e.sku == i.sku).toList() case final all)
          ShopItem(
            sku: i.sku,
            name: i.name,
            price: i.price,
            owned: all.isNotEmpty,
            endsAt: all.lastOrNull?.endsAt,
            left: all.any((e) => e.left != null)
                ? all.fold<int>(0, (n, e) => n + (e.left ?? 0))
                : null,
          ),
    ];
  }

  static Future<bool> owns(Session session, int me, String sku) async =>
      free.contains(sku) ||
      (await list(session, me)).any((i) => i.sku == sku && i.owned);

  static Future<List<Receipt>> receipts(Session session, int me) async => [
    for (final e in (await _mine(session, me)).reversed)
      if (catalog.where((i) => i.sku == e.sku).firstOrNull case final i?)
        Receipt(
          name: i.name,
          price: e.code.startsWith(_bought) ? i.price : null,
          at: e.createdAt,
        ),
  ];

  static const _bought = 'bought:';

  /// Practice buying. There is no other yet.
  static Future<void> buy(Session session, int me, String sku) async {
    item(sku);
    if (!practice(session)) {
      _no('not_open', 'Buying opens when Golmez is in Google Play.');
    }
    if (isLook(sku) && await owns(session, me, sku)) {
      _no('wrong_phase', 'That is yours already.');
    }
    await session.db.transaction(
      (tx) => give(session, me, sku, '$_bought${_letters(12)}', tx),
    );
  }

  /// Takes one of the days that are left. False when none is.
  static Future<bool> use(Session session, int me, String sku) =>
      session.db.transaction((tx) async {
        final e = await Entitlement.db.findFirstRow(
          session,
          where: (t) =>
              t.playerId.equals(me) & t.sku.equals(sku) & (t.left > 0),
          orderBy: (t) => t.id,
          transaction: tx,
          lockMode: LockMode.forUpdate,
        );
        if (e == null) return false;
        await Entitlement.db.updateRow(
          session,
          e.copyWith(left: e.left! - 1),
          transaction: tx,
        );
        return true;
      });

  static String _letters(int n) {
    const all = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    return [for (var i = 0; i < n; i++) all[r.nextInt(all.length)]].join();
  }

  /// A code that opens [sku] for the first [people] who type it.
  static Future<GiftCode> code(
    Session session,
    String sku,
    int people, {
    String? note,
    String? fromName,
  }) => GiftCode.db.insertRow(
    session,
    GiftCode(
      code: _letters(10),
      sku: sku,
      left: people,
      note: note,
      fromName: fromName,
    ),
  );

  static Future<Present> redeem(Session session, int me, String code) async {
    final gift = await session.db.transaction((tx) async {
      final gift = await GiftCode.db.findFirstRow(
        session,
        where: (t) => t.code.equals(code),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (gift == null || !catalog.any((i) => i.sku == gift.sku)) {
        _no('code_not_found', 'That code opens nothing.');
      }
      final had = await Entitlement.db.count(
        session,
        where: (t) =>
            t.playerId.equals(me) &
            (isLook(gift.sku) ? t.sku.equals(gift.sku) : t.code.equals(code)),
        transaction: tx,
      );
      // The code stays good, so a friend can have it.
      if (had > 0) _no('code_not_found', 'You have that already.');
      if (gift.left < 1) _no('code_not_found', 'That code has been used up.');
      await GiftCode.db.updateRow(
        session,
        gift.copyWith(left: gift.left - 1),
        transaction: tx,
      );
      await give(session, me, gift.sku, code, tx);
      return gift;
    });
    return Present(
      item: (await list(session, me)).firstWhere((i) => i.sku == gift.sku),
      note: gift.note,
      fromName: gift.fromName,
    );
  }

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
      endsAt: sku == house ? houseEnds(DateTime.now()) : null,
      left: sku == group || sku == fest ? 1 : null,
    ),
    transaction: tx,
  );

  /// Eight people are always free, in one table or two. More take an open
  /// house tonight, or one group day.
  static Future<void> maySeat(Session session, int me, int people) async {
    if (people <= 8 || !await Switches.isOn(session, Switches.prices)) return;
    if (people <= 32 && await owns(session, me, house)) return;
    if (people <= 40 && await use(session, me, group)) return;
    if (await use(session, me, fest)) return;
    _no('needs_house', '$people friends need a bigger house.');
  }
}
