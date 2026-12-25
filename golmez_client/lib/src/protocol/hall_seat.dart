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

abstract class HallSeat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HallSeat._({
    required this.playerId,
    required this.nickname,
    required this.person,
    this.table,
  });

  factory HallSeat({
    required int playerId,
    required String nickname,
    required int person,
    int? table,
  }) = _HallSeatImpl;

  factory HallSeat.fromJson(Map<String, dynamic> jsonSerialization) {
    return HallSeat(
      playerId: jsonSerialization['playerId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      person: jsonSerialization['person'] as int,
      table: jsonSerialization['table'] as int?,
    );
  }

  int playerId;

  String nickname;

  int person;

  /// Which table, counted from 1. Null until everyone is seated.
  int? table;

  /// Returns a shallow copy of this [HallSeat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HallSeat copyWith({
    int? playerId,
    String? nickname,
    int? person,
    int? table,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HallSeat',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (table != null) 'table': table,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HallSeat',
      'playerId': playerId,
      'nickname': nickname,
      'person': person,
      if (table != null) 'table': table,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HallSeatImpl extends HallSeat {
  _HallSeatImpl({
    required int playerId,
    required String nickname,
    required int person,
    int? table,
  }) : super._(
         playerId: playerId,
         nickname: nickname,
         person: person,
         table: table,
       );

  /// Returns a shallow copy of this [HallSeat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HallSeat copyWith({
    int? playerId,
    String? nickname,
    int? person,
    Object? table = _Undefined,
  }) {
    return HallSeat(
      playerId: playerId ?? this.playerId,
      nickname: nickname ?? this.nickname,
      person: person ?? this.person,
      table: table is int? ? table : this.table,
    );
  }
}
