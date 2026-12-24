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
import 'phase.dart' as _i5289tap;

abstract class Sitting
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Sitting._({
    this.id,
    required this.code,
    required this.hostId,
    required this.phase,
    this.snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.closedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Sitting({
    int? id,
    required String code,
    required int hostId,
    required _i5289tap.Phase phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt,
  }) = _SittingImpl;

  factory Sitting.fromJson(Map<String, dynamic> jsonSerialization) {
    return Sitting(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      hostId: jsonSerialization['hostId'] as int,
      phase: _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      snapshot: jsonSerialization['snapshot'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  int hostId;

  _i5289tap.Phase phase;

  String? snapshot;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? closedAt;

  /// Returns a shallow copy of this [Sitting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Sitting copyWith({
    int? id,
    String? code,
    int? hostId,
    _i5289tap.Phase? phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Sitting',
      if (id != null) 'id': id,
      'code': code,
      'hostId': hostId,
      'phase': phase.toJson(),
      if (snapshot != null) 'snapshot': snapshot,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Sitting',
      if (id != null) 'id': id,
      'code': code,
      'hostId': hostId,
      'phase': phase.toJson(),
      if (snapshot != null) 'snapshot': snapshot,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SittingImpl extends Sitting {
  _SittingImpl({
    int? id,
    required String code,
    required int hostId,
    required _i5289tap.Phase phase,
    String? snapshot,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt,
  }) : super._(
         id: id,
         code: code,
         hostId: hostId,
         phase: phase,
         snapshot: snapshot,
         createdAt: createdAt,
         updatedAt: updatedAt,
         closedAt: closedAt,
       );

  /// Returns a shallow copy of this [Sitting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Sitting copyWith({
    Object? id = _Undefined,
    String? code,
    int? hostId,
    _i5289tap.Phase? phase,
    Object? snapshot = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Sitting(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostId: hostId ?? this.hostId,
      phase: phase ?? this.phase,
      snapshot: snapshot is String? ? snapshot : this.snapshot,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      closedAt: closedAt is _isc.UndefinedSentinel ? this.closedAt : closedAt,
    );
  }
}
