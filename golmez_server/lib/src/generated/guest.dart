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
import 'package:serverpod/serverpod.dart' as _is;

abstract class Guest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  Guest._({
    required this.playerId,
    required this.nickname,
    required this.person,
    required this.turnAt,
    bool? online,
    this.awayMs,
    this.why,
  }) : online = online ?? true;

  factory Guest({
    required int playerId,
    required String nickname,
    required int person,
    required int turnAt,
    bool? online,
    int? awayMs,
    String? why,
  }) = _GuestImpl;

  factory Guest.fromJson(Map<String, dynamic> jsonSerialization) {
    return Guest(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      turnAt: jsonSerialization['turnAt'] as int,
      online: jsonSerialization['online'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['online']),
      awayMs: jsonSerialization['awayMs'] as int?,
      why: jsonSerialization['why'] as String?,
    );
  }

  /// Somebody near the table without a chair: the audience, or the waiting chair.
  int playerId;

  String nickname;

  int person;

  int turnAt;

  bool online;

  int? awayMs;

  String? why;

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Guest copyWith({
    int? playerId,
    String? nickname,
    int? person,
    int? turnAt,
    bool? online,
    int? awayMs,
    String? why,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Guest',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      'turnAt': turnAt,
      'online': online,
      if (awayMs != null) 'awayMs': awayMs,
      if (why != null) 'why': why,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestImpl extends Guest {
  _GuestImpl({
    required int playerId,
    required String nickname,
    required int person,
    required int turnAt,
    bool? online,
    int? awayMs,
    String? why,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         turnAt: turnAt,
         online: online,
         awayMs: awayMs,
         why: why,
       );

  /// Returns a shallow copy of this [Guest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Guest copyWith({
    int? playerId,
    String? nickname,
    int? person,
    int? turnAt,
    bool? online,
    Object? awayMs = _Undefined,
    Object? why = _Undefined,
  }) {
    return Guest(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      turnAt: turnAt ?? this.turnAt,
      online: online ?? this.online,
      awayMs: awayMs is int? ? awayMs : this.awayMs,
      why: why is String? ? why : this.why,
    );
  }
}
