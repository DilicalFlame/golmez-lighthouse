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
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:serverpod/serverpod.dart' as _is;
import 'plan.dart' as _ipaifbkf;

abstract class WeekPlan
    implements _is.SerializableModel, _is.ProtocolSerialization {
  WeekPlan._({
    required this.plan,
    required this.pours,
    this.warmth,
    this.myPour,
    required this.mine,
  });

  factory WeekPlan({
    required _ipaifbkf.Plan plan,
    required int pours,
    int? warmth,
    int? myPour,
    required bool mine,
  }) = _WeekPlanImpl;

  factory WeekPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return WeekPlan(
      plan: _iz5htk8q.Protocol().deserialize<_ipaifbkf.Plan>(
        jsonSerialization['plan'],
      ),
      pours: jsonSerialization['pours'] as int,
      warmth: jsonSerialization['warmth'] as int?,
      myPour: jsonSerialization['myPour'] as int?,
      mine: _is.BoolJsonExtension.fromJson(jsonSerialization['mine']),
    );
  }

  _ipaifbkf.Plan plan;

  int pours;

  /// Null until three people have poured.
  int? warmth;

  int? myPour;

  bool mine;

  /// Returns a shallow copy of this [WeekPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WeekPlan copyWith({
    _ipaifbkf.Plan? plan,
    int? pours,
    int? warmth,
    int? myPour,
    bool? mine,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WeekPlan',
      'plan': plan.toJson(),
      'pours': pours,
      if (warmth != null) 'warmth': warmth,
      if (myPour != null) 'myPour': myPour,
      'mine': mine,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WeekPlan',
      'plan': plan.toJsonForProtocol(),
      'pours': pours,
      if (warmth != null) 'warmth': warmth,
      if (myPour != null) 'myPour': myPour,
      'mine': mine,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WeekPlanImpl extends WeekPlan {
  _WeekPlanImpl({
    required _ipaifbkf.Plan plan,
    required int pours,
    int? warmth,
    int? myPour,
    required bool mine,
  }) : super._(
         plan: plan,
         pours: pours,
         warmth: warmth,
         myPour: myPour,
         mine: mine,
       );

  /// Returns a shallow copy of this [WeekPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WeekPlan copyWith({
    _ipaifbkf.Plan? plan,
    int? pours,
    Object? warmth = _Undefined,
    Object? myPour = _Undefined,
    bool? mine,
  }) {
    return WeekPlan(
      plan: plan ?? this.plan.copyWith(),
      pours: pours ?? this.pours,
      warmth: warmth is int? ? warmth : this.warmth,
      myPour: myPour is int? ? myPour : this.myPour,
      mine: mine ?? this.mine,
    );
  }
}
