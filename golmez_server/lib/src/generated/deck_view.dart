/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:serverpod/serverpod.dart' as _is;
import 'shop_item.dart' as _imoj6rw4;
import 'topic_card.dart' as _ix72jbte;

abstract class DeckView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  DeckView._({
    required this.item,
    required this.total,
    required this.cards,
  });

  factory DeckView({
    required _imoj6rw4.ShopItem item,
    required int total,
    required List<_ix72jbte.TopicCard> cards,
  }) = _DeckViewImpl;

  factory DeckView.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeckView(
      item: _iz5htk8q.Protocol().deserialize<_imoj6rw4.ShopItem>(
        jsonSerialization['item'],
      ),
      total: jsonSerialization['total'] as int,
      cards: _iz5htk8q.Protocol().deserialize<List<_ix72jbte.TopicCard>>(
        jsonSerialization['cards'],
      ),
    );
  }

  _imoj6rw4.ShopItem item;

  int total;

  /// All of them when owned, else the first three.
  List<_ix72jbte.TopicCard> cards;

  /// Returns a shallow copy of this [DeckView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DeckView copyWith({
    _imoj6rw4.ShopItem? item,
    int? total,
    List<_ix72jbte.TopicCard>? cards,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeckView',
      'item': item.toJson(),
      'total': total,
      'cards': cards.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeckView',
      'item': item.toJsonForProtocol(),
      'total': total,
      'cards': cards.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _DeckViewImpl extends DeckView {
  _DeckViewImpl({
    required _imoj6rw4.ShopItem item,
    required int total,
    required List<_ix72jbte.TopicCard> cards,
  }) : super._(
         item: item,
         total: total,
         cards: cards,
       );

  /// Returns a shallow copy of this [DeckView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DeckView copyWith({
    _imoj6rw4.ShopItem? item,
    int? total,
    List<_ix72jbte.TopicCard>? cards,
  }) {
    return DeckView(
      item: item ?? this.item.copyWith(),
      total: total ?? this.total,
      cards: cards ?? this.cards.map((e0) => e0.copyWith()).toList(),
    );
  }
}
