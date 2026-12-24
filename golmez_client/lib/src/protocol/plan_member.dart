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

abstract class PlanMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlanMember._({
    this.id,
    required this.planId,
    required this.playerId,
  });

  factory PlanMember({
    int? id,
    required int planId,
    required int playerId,
  }) = _PlanMemberImpl;

  factory PlanMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanMember(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      playerId: jsonSerialization['playerId'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int planId;

  int playerId;

  /// Returns a shallow copy of this [PlanMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlanMember copyWith({
    int? id,
    int? planId,
    int? playerId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanMember',
      if (id != null) 'id': id,
      'planId': planId,
      'playerId': playerId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanMember',
      if (id != null) 'id': id,
      'planId': planId,
      'playerId': playerId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanMemberImpl extends PlanMember {
  _PlanMemberImpl({
    int? id,
    required int planId,
    required int playerId,
  }) : super._(
         id: id,
         planId: planId,
         playerId: playerId,
       );

  /// Returns a shallow copy of this [PlanMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlanMember copyWith({
    Object? id = _Undefined,
    int? planId,
    int? playerId,
  }) {
    return PlanMember(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      playerId: playerId ?? this.playerId,
    );
  }
}
