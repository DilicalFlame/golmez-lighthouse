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
import 'package:golmez_client/src/protocol/protocol.dart' as _i3xxop22;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'shop_item.dart' as _imoj6rw4;
import 'topic_card.dart' as _ix72jbte;

abstract class DeckView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      item: _i3xxop22.Protocol().deserialize<_imoj6rw4.ShopItem>(
        jsonSerialization['item'],
      ),
      total: jsonSerialization['total'] as int,
      cards: _i3xxop22.Protocol().deserialize<List<_ix72jbte.TopicCard>>(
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
  @_isc.useResult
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
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
