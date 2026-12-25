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

abstract class LabPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LabPlan._({
    required this.planId,
    required this.topic,
    required this.asText,
    required this.owl,
    this.people,
    this.mine,
  });

  factory LabPlan({
    required int planId,
    required String topic,
    required String asText,
    required int owl,
    int? people,
    int? mine,
  }) = _LabPlanImpl;

  factory LabPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return LabPlan(
      planId: jsonSerialization['planId'] as int,
      topic: jsonSerialization['topic'] as String,
      asText: jsonSerialization['asText'] as String,
      owl: jsonSerialization['owl'] as int,
      people: jsonSerialization['people'] as int?,
      mine: jsonSerialization['mine'] as int?,
    );
  }

  int planId;

  String topic;

  String asText;

  int owl;

  /// Usual mark given by people. Null until somebody has.
  int? people;

  int? mine;

  /// Returns a shallow copy of this [LabPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LabPlan copyWith({
    int? planId,
    String? topic,
    String? asText,
    int? owl,
    int? people,
    int? mine,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LabPlan',
      'planId': planId,
      'topic': topic,
      'asText': asText,
      'owl': owl,
      if (people != null) 'people': people,
      if (mine != null) 'mine': mine,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LabPlan',
      'planId': planId,
      'topic': topic,
      'asText': asText,
      'owl': owl,
      if (people != null) 'people': people,
      if (mine != null) 'mine': mine,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LabPlanImpl extends LabPlan {
  _LabPlanImpl({
    required int planId,
    required String topic,
    required String asText,
    required int owl,
    int? people,
    int? mine,
  }) : super._(
         planId: planId,
         topic: topic,
         asText: asText,
         owl: owl,
         people: people,
         mine: mine,
       );

  /// Returns a shallow copy of this [LabPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LabPlan copyWith({
    int? planId,
    String? topic,
    String? asText,
    int? owl,
    Object? people = _Undefined,
    Object? mine = _Undefined,
  }) {
    return LabPlan(
      planId: planId ?? this.planId,
      topic: topic ?? this.topic,
      asText: asText ?? this.asText,
      owl: owl ?? this.owl,
      people: people is int? ? people : this.people,
      mine: mine is int? ? mine : this.mine,
    );
  }
}
