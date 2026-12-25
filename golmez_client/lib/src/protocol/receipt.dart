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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Receipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Receipt._({
    required this.name,
    this.price,
    required this.at,
  });

  factory Receipt({
    required String name,
    int? price,
    required DateTime at,
  }) = _ReceiptImpl;

  factory Receipt.fromJson(Map<String, dynamic> jsonSerialization) {
    return Receipt(
      name: jsonSerialization['name'] as String,
      price: jsonSerialization['price'] as int?,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  String name;

  /// Null was a present.
  int? price;

  DateTime at;

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Receipt copyWith({
    String? name,
    int? price,
    DateTime? at,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Receipt',
      'name': name,
      if (price != null) 'price': price,
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Receipt',
      'name': name,
      if (price != null) 'price': price,
      'at': at.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReceiptImpl extends Receipt {
  _ReceiptImpl({
    required String name,
    int? price,
    required DateTime at,
  }) : super._(
         name: name,
         price: price,
         at: at,
       );

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Receipt copyWith({
    String? name,
    Object? price = _Undefined,
    DateTime? at,
  }) {
    return Receipt(
      name: name ?? this.name,
      price: price is int? ? price : this.price,
      at: at ?? this.at,
    );
  }
}
