import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../safety/stop_list.dart';
import '../shop/shop.dart';
import '../table/tables.dart';

/// Places, chairs, cups and bigger evenings. Joining a table is always free.
class ShopEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<int> _me(Session session) async => (await Tables.player(session)).id!;

  Future<List<ShopItem>> list(Session session) async =>
      Shop.list(session, await _me(session));

  /// Whether buying is only practice here, without money.
  Future<bool> practice(Session session) async => Shop.practice(session);

  Future<void> buy(Session session, String sku) async {
    final me = await _me(session);
    Tables.aiCalls.use(me);
    await Shop.buy(session, me, sku);
  }

  Future<List<Receipt>> receipts(Session session) async =>
      Shop.receipts(session, await _me(session));

  /// A look for a friend, as a code with a line from me.
  Future<GiftCode> wrap(Session session, String sku, String note) async {
    final p = await Tables.player(session);
    Shop.item(sku);
    if (!Shop.practice(session)) {
      throw TableException(
        code: 'not_open',
        message: 'Buying opens when Golmez is in Google Play.',
      );
    }
    if (!isLook(sku) || note.length > 80) {
      throw TableException(code: 'limit_reached', message: 'One short line.');
    }
    Tables.aiCalls.use(p.id!);
    final words = note.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (words.isNotEmpty) await StopList.check(session, words);
    return Shop.code(session, sku, 1, note: words, fromName: p.nickname);
  }

  /// A present, or a code from the keepers.
  Future<Present> redeem(Session session, String code) async {
    final me = await _me(session);
    if (Tables.wrongCodes.blocked(me)) {
      throw TableException(code: 'limit_reached', message: 'Wait a minute.');
    }
    try {
      return await Shop.redeem(session, me, code.trim().toUpperCase());
    } on TableException {
      Tables.wrongCodes.add(me);
      rethrow;
    }
  }

  /// 'place:rain' for my tables from now on, 'chair:bean' for me at any table,
  /// 'cup:kulhad' for my tables.
  Future<Player> use(Session session, String sku) async {
    final p = await Tables.player(session);
    if (!await Shop.owns(session, p.id!, sku)) {
      throw TableException(
        code: 'not_yours',
        message: 'That is not yours yet.',
      );
    }
    final id = sku.split(':').last;
    return Player.db.updateRow(
      session,
      switch (sku.split(':').first) {
        'place' => p.copyWith(look: id),
        'chair' => p.copyWith(chair: id),
        'cup' => p.copyWith(cup: id),
        _ => p,
      },
    );
  }
}
