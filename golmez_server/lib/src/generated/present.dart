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

abstract class Present
    implements _is.SerializableModel, _is.ProtocolSerialization {
  Present._({
    required this.item,
    this.note,
    this.fromName,
  });

  factory Present({
    required _imoj6rw4.ShopItem item,
    String? note,
    String? fromName,
  }) = _PresentImpl;

  factory Present.fromJson(Map<String, dynamic> jsonSerialization) {
    return Present(
      item: _iz5htk8q.Protocol().deserialize<_imoj6rw4.ShopItem>(
        jsonSerialization['item'],
      ),
      note: jsonSerialization['note'] as String?,
      fromName: jsonSerialization['fromName'] as String?,
    );
  }

  /// What a code opened, and what came with it.
  _imoj6rw4.ShopItem item;

  String? note;

  String? fromName;

  /// Returns a shallow copy of this [Present]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Present copyWith({
    _imoj6rw4.ShopItem? item,
    String? note,
    String? fromName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Present',
      'item': item.toJson(),
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Present',
      'item': item.toJsonForProtocol(),
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PresentImpl extends Present {
  _PresentImpl({
    required _imoj6rw4.ShopItem item,
    String? note,
    String? fromName,
  }) : super._(
         item: item,
         note: note,
         fromName: fromName,
       );

  /// Returns a shallow copy of this [Present]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Present copyWith({
    _imoj6rw4.ShopItem? item,
    Object? note = _Undefined,
    Object? fromName = _Undefined,
  }) {
    return Present(
      item: item ?? this.item.copyWith(),
      note: note is String? ? note : this.note,
      fromName: fromName is String? ? fromName : this.fromName,
    );
  }
}
