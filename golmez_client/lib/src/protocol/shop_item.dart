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

abstract class ShopItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ShopItem._({
    required this.sku,
    required this.name,
    required this.price,
    required this.what,
    required this.owned,
    this.endsAt,
    this.left,
  });

  factory ShopItem({
    required String sku,
    required String name,
    required int price,
    required List<String> what,
    required bool owned,
    DateTime? endsAt,
    int? left,
  }) = _ShopItemImpl;

  factory ShopItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShopItem(
      sku: jsonSerialization['sku'] as String,
      name: jsonSerialization['name'] as String,
      price: jsonSerialization['price'] as int,
      what: _i3xxop22.Protocol().deserialize<List<String>>(
        jsonSerialization['what'],
      ),
      owned: _isc.BoolJsonExtension.fromJson(jsonSerialization['owned']),
      endsAt: jsonSerialization['endsAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
      left: jsonSerialization['left'] as int?,
    );
  }

  String sku;

  String name;

  /// In rupees.
  int price;

  List<String> what;

  bool owned;

  DateTime? endsAt;

  int? left;

  /// Returns a shallow copy of this [ShopItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ShopItem copyWith({
    String? sku,
    String? name,
    int? price,
    List<String>? what,
    bool? owned,
    DateTime? endsAt = const _isc.$UndefinedDateTime(),
    int? left,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShopItem',
      'sku': sku,
      'name': name,
      'price': price,
      'what': what.toJson(),
      'owned': owned,
      if (endsAt != null) 'endsAt': endsAt?.toJson(),
      if (left != null) 'left': left,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShopItem',
      'sku': sku,
      'name': name,
      'price': price,
      'what': what.toJson(),
      'owned': owned,
      if (endsAt != null) 'endsAt': endsAt?.toJson(),
      if (left != null) 'left': left,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShopItemImpl extends ShopItem {
  _ShopItemImpl({
    required String sku,
    required String name,
    required int price,
    required List<String> what,
    required bool owned,
    DateTime? endsAt,
    int? left,
  }) : super._(
         sku: sku,
         name: name,
         price: price,
         what: what,
         owned: owned,
         endsAt: endsAt,
         left: left,
       );

  /// Returns a shallow copy of this [ShopItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ShopItem copyWith({
    String? sku,
    String? name,
    int? price,
    List<String>? what,
    bool? owned,
    DateTime? endsAt = const _isc.$UndefinedDateTime(),
    Object? left = _Undefined,
  }) {
    return ShopItem(
      sku: sku ?? this.sku,
      name: name ?? this.name,
      price: price ?? this.price,
      what: what ?? this.what.map((e0) => e0).toList(),
      owned: owned ?? this.owned,
      endsAt: endsAt is _isc.UndefinedSentinel ? this.endsAt : endsAt,
      left: left is int? ? left : this.left,
    );
  }
}
