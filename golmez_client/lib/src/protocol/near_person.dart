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

abstract class NearPerson
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearPerson._({
    required this.playerId,
    required this.nickname,
    required this.person,
  });

  factory NearPerson({
    required int playerId,
    required String nickname,
    required int person,
  }) = _NearPersonImpl;

  factory NearPerson.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearPerson(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
    );
  }

  int playerId;

  String nickname;

  int person;

  /// Returns a shallow copy of this [NearPerson]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearPerson copyWith({
    int? playerId,
    String? nickname,
    int? person,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearPerson',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearPerson',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NearPersonImpl extends NearPerson {
  _NearPersonImpl({
    required int playerId,
    required String nickname,
    required int person,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
       );

  /// Returns a shallow copy of this [NearPerson]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearPerson copyWith({
    int? playerId,
    String? nickname,
    int? person,
  }) {
    return NearPerson(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
    );
  }
}
