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
import 'hall_stage.dart' as _iu59noo7;

abstract class HallEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HallEvent._({
    required this.id,
    required this.code,
    required this.topic,
    required this.stage,
    required this.at,
    required this.planned,
    required this.people,
    required this.tables,
    required this.plans,
    required this.worked,
    this.score,
  });

  factory HallEvent({
    required int id,
    required String code,
    required String topic,
    required _iu59noo7.HallStage stage,
    required DateTime at,
    required bool planned,
    required int people,
    required int tables,
    required int plans,
    required int worked,
    int? score,
  }) = _HallEventImpl;

  factory HallEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return HallEvent(
      id: jsonSerialization['id'] as int,
      code: jsonSerialization['code'] as String,
      topic: jsonSerialization['topic'] as String,
      stage: _iu59noo7.HallStage.fromJson(
        (jsonSerialization['stage'] as String),
      ),
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      planned: _isc.BoolJsonExtension.fromJson(jsonSerialization['planned']),
      people: jsonSerialization['people'] as int,
      tables: jsonSerialization['tables'] as int,
      plans: jsonSerialization['plans'] as int,
      worked: jsonSerialization['worked'] as int,
      score: jsonSerialization['score'] as int?,
    );
  }

  /// One row of the host's list, planned or past.
  int id;

  String code;

  String topic;

  _iu59noo7.HallStage stage;

  DateTime at;

  bool planned;

  int people;

  int tables;

  int plans;

  int worked;

  int? score;

  /// Returns a shallow copy of this [HallEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HallEvent copyWith({
    int? id,
    String? code,
    String? topic,
    _iu59noo7.HallStage? stage,
    DateTime? at,
    bool? planned,
    int? people,
    int? tables,
    int? plans,
    int? worked,
    int? score,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HallEvent',
      'id': id,
      'code': code,
      'topic': topic,
      'stage': stage.toJson(),
      'at': at.toJson(),
      'planned': planned,
      'people': people,
      'tables': tables,
      'plans': plans,
      'worked': worked,
      if (score != null) 'score': score,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HallEvent',
      'id': id,
      'code': code,
      'topic': topic,
      'stage': stage.toJson(),
      'at': at.toJson(),
      'planned': planned,
      'people': people,
      'tables': tables,
      'plans': plans,
      'worked': worked,
      if (score != null) 'score': score,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HallEventImpl extends HallEvent {
  _HallEventImpl({
    required int id,
    required String code,
    required String topic,
    required _iu59noo7.HallStage stage,
    required DateTime at,
    required bool planned,
    required int people,
    required int tables,
    required int plans,
    required int worked,
    int? score,
  }) : super._(
         id: id,
         code: code,
         topic: topic,
         stage: stage,
         at: at,
         planned: planned,
         people: people,
         tables: tables,
         plans: plans,
         worked: worked,
         score: score,
       );

  /// Returns a shallow copy of this [HallEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HallEvent copyWith({
    int? id,
    String? code,
    String? topic,
    _iu59noo7.HallStage? stage,
    DateTime? at,
    bool? planned,
    int? people,
    int? tables,
    int? plans,
    int? worked,
    Object? score = _Undefined,
  }) {
    return HallEvent(
      id: id ?? this.id,
      code: code ?? this.code,
      topic: topic ?? this.topic,
      stage: stage ?? this.stage,
      at: at ?? this.at,
      planned: planned ?? this.planned,
      people: people ?? this.people,
      tables: tables ?? this.tables,
      plans: plans ?? this.plans,
      worked: worked ?? this.worked,
      score: score is int? ? score : this.score,
    );
  }
}
