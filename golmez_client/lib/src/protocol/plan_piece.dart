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
import 'piece_kind.dart' as _ig8b4d4j;

abstract class PlanPiece
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlanPiece._({
    int? id,
    required this.kind,
    this.text,
    double? x,
    double? y,
    this.fromId,
    this.toId,
    this.label,
    this.points,
    int? pen,
    this.chitId,
    int? version,
    bool? removed,
  }) : id = id ?? 0,
       x = x ?? 0.0,
       y = y ?? 0.0,
       pen = pen ?? 0,
       version = version ?? 0,
       removed = removed ?? false;

  factory PlanPiece({
    int? id,
    required _ig8b4d4j.PieceKind kind,
    String? text,
    double? x,
    double? y,
    int? fromId,
    int? toId,
    String? label,
    List<double>? points,
    int? pen,
    int? chitId,
    int? version,
    bool? removed,
  }) = _PlanPieceImpl;

  factory PlanPiece.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanPiece(
      id: jsonSerialization['id'] as int?,
      kind: _ig8b4d4j.PieceKind.fromJson((jsonSerialization['kind'] as String)),
      text: jsonSerialization['text'] as String?,
      x: (jsonSerialization['x'] as num?)?.toDouble(),
      y: (jsonSerialization['y'] as num?)?.toDouble(),
      fromId: jsonSerialization['fromId'] as int?,
      toId: jsonSerialization['toId'] as int?,
      label: jsonSerialization['label'] as String?,
      points: jsonSerialization['points'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<List<double>>(
              jsonSerialization['points'],
            ),
      pen: jsonSerialization['pen'] as int?,
      chitId: jsonSerialization['chitId'] as int?,
      version: jsonSerialization['version'] as int?,
      removed: jsonSerialization['removed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['removed']),
    );
  }

  int id;

  _ig8b4d4j.PieceKind kind;

  String? text;

  double x;

  double y;

  int? fromId;

  int? toId;

  String? label;

  List<double>? points;

  int pen;

  int? chitId;

  int version;

  bool removed;

  /// Returns a shallow copy of this [PlanPiece]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlanPiece copyWith({
    int? id,
    _ig8b4d4j.PieceKind? kind,
    String? text,
    double? x,
    double? y,
    int? fromId,
    int? toId,
    String? label,
    List<double>? points = const _isc.$UndefinedList<double>(),
    int? pen,
    int? chitId,
    int? version,
    bool? removed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanPiece',
      'id': id,
      'kind': kind.toJson(),
      if (text != null) 'text': text,
      'x': x,
      'y': y,
      if (fromId != null) 'fromId': fromId,
      if (toId != null) 'toId': toId,
      if (label != null) 'label': label,
      if (points != null) 'points': points?.toJson(),
      'pen': pen,
      if (chitId != null) 'chitId': chitId,
      'version': version,
      'removed': removed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanPiece',
      'id': id,
      'kind': kind.toJson(),
      if (text != null) 'text': text,
      'x': x,
      'y': y,
      if (fromId != null) 'fromId': fromId,
      if (toId != null) 'toId': toId,
      if (label != null) 'label': label,
      if (points != null) 'points': points?.toJson(),
      'pen': pen,
      if (chitId != null) 'chitId': chitId,
      'version': version,
      'removed': removed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlanPieceImpl extends PlanPiece {
  _PlanPieceImpl({
    int? id,
    required _ig8b4d4j.PieceKind kind,
    String? text,
    double? x,
    double? y,
    int? fromId,
    int? toId,
    String? label,
    List<double>? points,
    int? pen,
    int? chitId,
    int? version,
    bool? removed,
  }) : super._(
         id: id,
         kind: kind,
         text: text,
         x: x,
         y: y,
         fromId: fromId,
         toId: toId,
         label: label,
         points: points,
         pen: pen,
         chitId: chitId,
         version: version,
         removed: removed,
       );

  /// Returns a shallow copy of this [PlanPiece]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlanPiece copyWith({
    int? id,
    _ig8b4d4j.PieceKind? kind,
    Object? text = _Undefined,
    double? x,
    double? y,
    Object? fromId = _Undefined,
    Object? toId = _Undefined,
    Object? label = _Undefined,
    List<double>? points = const _isc.$UndefinedList<double>(),
    int? pen,
    Object? chitId = _Undefined,
    int? version,
    bool? removed,
  }) {
    return PlanPiece(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      text: text is String? ? text : this.text,
      x: x ?? this.x,
      y: y ?? this.y,
      fromId: fromId is int? ? fromId : this.fromId,
      toId: toId is int? ? toId : this.toId,
      label: label is String? ? label : this.label,
      points: points is _isc.UndefinedSentinel
          ? this.points?.map((e0) => e0).toList()
          : points,
      pen: pen ?? this.pen,
      chitId: chitId is int? ? chitId : this.chitId,
      version: version ?? this.version,
      removed: removed ?? this.removed,
    );
  }
}
