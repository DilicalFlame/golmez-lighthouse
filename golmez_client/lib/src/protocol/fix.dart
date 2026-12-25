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
import 'package:golmez_client/src/protocol/protocol.dart' as _i3xxop22;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;

abstract class Fix
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Fix._({
    this.planId,
    required this.title,
    required this.shape,
    required this.pieces,
    this.score,
    this.why,
  });

  factory Fix({
    int? planId,
    required String title,
    required _isaxhi7j.PlanShape shape,
    required List<_is1x1ljm.PlanPiece> pieces,
    int? score,
    String? why,
  }) = _FixImpl;

  factory Fix.fromJson(Map<String, dynamic> jsonSerialization) {
    return Fix(
      planId: jsonSerialization['planId'] as int?,
      title: jsonSerialization['title'] as String,
      shape: _isaxhi7j.PlanShape.fromJson(
        (jsonSerialization['shape'] as String),
      ),
      pieces: _i3xxop22.Protocol().deserialize<List<_is1x1ljm.PlanPiece>>(
        jsonSerialization['pieces'],
      ),
      score: jsonSerialization['score'] as int?,
      why: jsonSerialization['why'] as String?,
    );
  }

  /// The broken plan a Fixer Table starts from.
  int? planId;

  String title;

  _isaxhi7j.PlanShape shape;

  List<_is1x1ljm.PlanPiece> pieces;

  int? score;

  String? why;

  /// Returns a shallow copy of this [Fix]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Fix copyWith({
    int? planId,
    String? title,
    _isaxhi7j.PlanShape? shape,
    List<_is1x1ljm.PlanPiece>? pieces,
    int? score,
    String? why,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Fix',
      if (planId != null) 'planId': planId,
      'title': title,
      'shape': shape.toJson(),
      'pieces': pieces.toJson(valueToJson: (v) => v.toJson()),
      if (score != null) 'score': score,
      if (why != null) 'why': why,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Fix',
      if (planId != null) 'planId': planId,
      'title': title,
      'shape': shape.toJson(),
      'pieces': pieces.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (score != null) 'score': score,
      if (why != null) 'why': why,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FixImpl extends Fix {
  _FixImpl({
    int? planId,
    required String title,
    required _isaxhi7j.PlanShape shape,
    required List<_is1x1ljm.PlanPiece> pieces,
    int? score,
    String? why,
  }) : super._(
         planId: planId,
         title: title,
         shape: shape,
         pieces: pieces,
         score: score,
         why: why,
       );

  /// Returns a shallow copy of this [Fix]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Fix copyWith({
    Object? planId = _Undefined,
    String? title,
    _isaxhi7j.PlanShape? shape,
    List<_is1x1ljm.PlanPiece>? pieces,
    Object? score = _Undefined,
    Object? why = _Undefined,
  }) {
    return Fix(
      planId: planId is int? ? planId : this.planId,
      title: title ?? this.title,
      shape: shape ?? this.shape,
      pieces: pieces ?? this.pieces.map((e0) => e0.copyWith()).toList(),
      score: score is int? ? score : this.score,
      why: why is String? ? why : this.why,
    );
  }
}
