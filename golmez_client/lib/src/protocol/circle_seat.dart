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

abstract class CircleSeat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CircleSeat._({
    required this.nickname,
    required this.person,
  });

  factory CircleSeat({
    required String nickname,
    required int person,
  }) = _CircleSeatImpl;

  factory CircleSeat.fromJson(Map<String, dynamic> jsonSerialization) {
    return CircleSeat(
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
    );
  }

  String nickname;

  int person;

  /// Returns a shallow copy of this [CircleSeat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CircleSeat copyWith({
    String? nickname,
    int? person,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CircleSeat',
      'nickname': nickname,
      'person': person,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CircleSeat',
      'nickname': nickname,
      'person': person,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CircleSeatImpl extends CircleSeat {
  _CircleSeatImpl({
    required String nickname,
    required int person,
  }) : super._(
         nickname: nickname,
         person: person,
       );

  /// Returns a shallow copy of this [CircleSeat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CircleSeat copyWith({
    String? nickname,
    int? person,
  }) {
    return CircleSeat(
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
    );
  }
}
