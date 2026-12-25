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

abstract class GuestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuestView._({
    required this.playerId,
    required this.nickname,
    required this.person,
    this.why,
  });

  factory GuestView({
    required int playerId,
    required String nickname,
    required int person,
    String? why,
  }) = _GuestViewImpl;

  factory GuestView.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestView(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      why: jsonSerialization['why'] as String?,
    );
  }

  int playerId;

  String nickname;

  int person;

  String? why;

  /// Returns a shallow copy of this [GuestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuestView copyWith({
    int? playerId,
    String? nickname,
    int? person,
    String? why,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestView',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (why != null) 'why': why,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestView',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (why != null) 'why': why,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestViewImpl extends GuestView {
  _GuestViewImpl({
    required int playerId,
    required String nickname,
    required int person,
    String? why,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         why: why,
       );

  /// Returns a shallow copy of this [GuestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuestView copyWith({
    int? playerId,
    String? nickname,
    int? person,
    Object? why = _Undefined,
  }) {
    return GuestView(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      why: why is String? ? why : this.why,
    );
  }
}
