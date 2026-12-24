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

abstract class Hand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Hand._({
    required this.playerId,
    this.pieceId,
    required this.x,
    required this.y,
  });

  factory Hand({
    required int playerId,
    int? pieceId,
    required double x,
    required double y,
  }) = _HandImpl;

  factory Hand.fromJson(Map<String, dynamic> jsonSerialization) {
    return Hand(
      playerId: jsonSerialization['playerId'] as int,
      pieceId: jsonSerialization['pieceId'] as int?,
      x: (jsonSerialization['x'] as num).toDouble(),
      y: (jsonSerialization['y'] as num).toDouble(),
    );
  }

  int playerId;

  int? pieceId;

  double x;

  double y;

  /// Returns a shallow copy of this [Hand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Hand copyWith({
    int? playerId,
    int? pieceId,
    double? x,
    double? y,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Hand',
      'playerId': playerId,
      if (pieceId != null) 'pieceId': pieceId,
      'x': x,
      'y': y,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Hand',
      'playerId': playerId,
      if (pieceId != null) 'pieceId': pieceId,
      'x': x,
      'y': y,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandImpl extends Hand {
  _HandImpl({
    required int playerId,
    int? pieceId,
    required double x,
    required double y,
  }) : super._(
         playerId: playerId,
         pieceId: pieceId,
         x: x,
         y: y,
       );

  /// Returns a shallow copy of this [Hand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Hand copyWith({
    int? playerId,
    Object? pieceId = _Undefined,
    double? x,
    double? y,
  }) {
    return Hand(
      playerId: playerId ?? this.playerId,
      pieceId: pieceId is int? ? pieceId : this.pieceId,
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }
}
