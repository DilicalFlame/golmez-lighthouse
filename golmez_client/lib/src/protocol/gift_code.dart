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

abstract class GiftCode
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GiftCode._({
    this.id,
    required this.code,
    required this.sku,
    required this.left,
    this.note,
    this.fromName,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GiftCode({
    int? id,
    required String code,
    required String sku,
    required int left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  }) = _GiftCodeImpl;

  factory GiftCode.fromJson(Map<String, dynamic> jsonSerialization) {
    return GiftCode(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      sku: jsonSerialization['sku'] as String,
      left: jsonSerialization['left'] as int,
      note: jsonSerialization['note'] as String?,
      fromName: jsonSerialization['fromName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String sku;

  int left;

  /// A present carries a line from whoever sent it.
  String? note;

  String? fromName;

  DateTime createdAt;

  /// Returns a shallow copy of this [GiftCode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GiftCode copyWith({
    int? id,
    String? code,
    String? sku,
    int? left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GiftCode',
      if (id != null) 'id': id,
      'code': code,
      'sku': sku,
      'left': left,
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GiftCode',
      if (id != null) 'id': id,
      'code': code,
      'sku': sku,
      'left': left,
      if (note != null) 'note': note,
      if (fromName != null) 'fromName': fromName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GiftCodeImpl extends GiftCode {
  _GiftCodeImpl({
    int? id,
    required String code,
    required String sku,
    required int left,
    String? note,
    String? fromName,
    DateTime? createdAt,
  }) : super._(
         id: id,
         code: code,
         sku: sku,
         left: left,
         note: note,
         fromName: fromName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GiftCode]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GiftCode copyWith({
    Object? id = _Undefined,
    String? code,
    String? sku,
    int? left,
    Object? note = _Undefined,
    Object? fromName = _Undefined,
    DateTime? createdAt,
  }) {
    return GiftCode(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      sku: sku ?? this.sku,
      left: left ?? this.left,
      note: note is String? ? note : this.note,
      fromName: fromName is String? ? fromName : this.fromName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
