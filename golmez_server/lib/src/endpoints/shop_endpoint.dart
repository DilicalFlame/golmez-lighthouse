import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shop/paid_decks.dart';
import '../shop/shop.dart';
import '../table/tables.dart';

/// Decks, looks and the pass. Joining a table is always free.
class ShopEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<ShopItem>> list(Session session) async =>
      Shop.list(session, (await Tables.player(session)).id!);

  /// A gift or campus code.
  Future<List<ShopItem>> redeem(Session session, String code) async {
    final me = (await Tables.player(session)).id!;
    if (Tables.wrongCodes.blocked(me)) {
      throw TableException(code: 'limit_reached', message: 'Wait a minute.');
    }
    try {
      await Shop.redeem(session, me, code.trim().toUpperCase());
    } on TableException {
      Tables.wrongCodes.add(me);
      rethrow;
    }
    return Shop.list(session, me);
  }

  Future<DeckView> deck(Session session, String sku) async {
    final me = (await Tables.player(session)).id!;
    final cards = paidDecks[sku.replaceFirst('deck:', '')]?.cards;
    final item = (await Shop.list(
      session,
      me,
    )).where((i) => i.sku == sku).firstOrNull;
    if (cards == null || item == null) {
      throw TableException(code: 'empty', message: 'There is no such deck.');
    }
    return DeckView(
      item: item,
      total: cards.length,
      cards: item.owned ? cards : cards.take(3).toList(),
    );
  }

  /// How my tables look from now on.
  Future<Player> use(Session session, String look) async {
    final p = await Tables.player(session);
    if (look != 'mango' && !await Shop.owns(session, p.id!, 'look:$look')) {
      throw TableException(
        code: 'needs_pass',
        message: 'That table is not yours yet.',
      );
    }
    return Player.db.updateRow(session, p.copyWith(look: look));
  }
}
