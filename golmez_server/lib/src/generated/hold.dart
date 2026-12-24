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

abstract class Hold
    implements _is.SerializableModel, _is.ProtocolSerialization {
  Hold._({
    required this.pieceId,
    required this.playerId,
    required this.untilMs,
  });

  factory Hold({
    required int pieceId,
    required int playerId,
    required int untilMs,
  }) = _HoldImpl;

  factory Hold.fromJson(Map<String, dynamic> jsonSerialization) {
    return Hold(
      pieceId: jsonSerialization['pieceId'] as int,
      playerId: jsonSerialization['playerId'] as int,
      untilMs: jsonSerialization['untilMs'] as int,
    );
  }

  int pieceId;

  int playerId;

  int untilMs;

  /// Returns a shallow copy of this [Hold]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Hold copyWith({
    int? pieceId,
    int? playerId,
    int? untilMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Hold',
      'pieceId': pieceId,
      'playerId': playerId,
      'untilMs': untilMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Hold',
      'pieceId': pieceId,
      'playerId': playerId,
      'untilMs': untilMs,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _HoldImpl extends Hold {
  _HoldImpl({
    required int pieceId,
    required int playerId,
    required int untilMs,
  }) : super._(
         pieceId: pieceId,
         playerId: playerId,
         untilMs: untilMs,
       );

  /// Returns a shallow copy of this [Hold]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Hold copyWith({
    int? pieceId,
    int? playerId,
    int? untilMs,
  }) {
    return Hold(
      pieceId: pieceId ?? this.pieceId,
      playerId: playerId ?? this.playerId,
      untilMs: untilMs ?? this.untilMs,
    );
  }
}
