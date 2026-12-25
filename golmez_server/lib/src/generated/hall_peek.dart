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
import 'phase.dart' as _i5289tap;
import 'plan.dart' as _ipaifbkf;

abstract class HallPeek
    implements _is.SerializableModel, _is.ProtocolSerialization {
  HallPeek._({
    required this.n,
    required this.people,
    this.phase,
    this.startedMs,
    this.endsMs,
    required this.silent,
    required this.done,
    this.plan,
    required this.pours,
    this.warmth,
    this.myPour,
  });

  factory HallPeek({
    required int n,
    required List<int> people,
    _i5289tap.Phase? phase,
    int? startedMs,
    int? endsMs,
    required int silent,
    required bool done,
    _ipaifbkf.Plan? plan,
    required int pours,
    int? warmth,
    int? myPour,
  }) = _HallPeekImpl;

  factory HallPeek.fromJson(Map<String, dynamic> jsonSerialization) {
    return HallPeek(
      n: jsonSerialization['n'] as int,
      people: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['people'],
      ),
      phase: jsonSerialization['phase'] == null
          ? null
          : _i5289tap.Phase.fromJson((jsonSerialization['phase'] as String)),
      startedMs: jsonSerialization['startedMs'] as int?,
      endsMs: jsonSerialization['endsMs'] as int?,
      silent: jsonSerialization['silent'] as int,
      done: _is.BoolJsonExtension.fromJson(jsonSerialization['done']),
      plan: jsonSerialization['plan'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_ipaifbkf.Plan>(
              jsonSerialization['plan'],
            ),
      pours: jsonSerialization['pours'] as int,
      warmth: jsonSerialization['warmth'] as int?,
      myPour: jsonSerialization['myPour'] as int?,
    );
  }

  /// Progress only. The plan is here when all plans are shown, the marks last.
  int n;

  List<int> people;

  _i5289tap.Phase? phase;

  int? startedMs;

  int? endsMs;

  int silent;

  bool done;

  _ipaifbkf.Plan? plan;

  int pours;

  int? warmth;

  int? myPour;

  /// Returns a shallow copy of this [HallPeek]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HallPeek copyWith({
    int? n,
    List<int>? people,
    _i5289tap.Phase? phase,
    int? startedMs,
    int? endsMs,
    int? silent,
    bool? done,
    _ipaifbkf.Plan? plan = const _UndefinedHallPeek$plan(),
    int? pours,
    int? warmth,
    int? myPour,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HallPeek',
      'n': n,
      'people': people.toJson(),
      if (phase != null) 'phase': phase?.toJson(),
      if (startedMs != null) 'startedMs': startedMs,
      if (endsMs != null) 'endsMs': endsMs,
      'silent': silent,
      'done': done,
      if (plan != null) 'plan': plan?.toJson(),
      'pours': pours,
      if (warmth != null) 'warmth': warmth,
      if (myPour != null) 'myPour': myPour,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HallPeek',
      'n': n,
      'people': people.toJson(),
      if (phase != null) 'phase': phase?.toJson(),
      if (startedMs != null) 'startedMs': startedMs,
      if (endsMs != null) 'endsMs': endsMs,
      'silent': silent,
      'done': done,
      if (plan != null) 'plan': plan?.toJsonForProtocol(),
      'pours': pours,
      if (warmth != null) 'warmth': warmth,
      if (myPour != null) 'myPour': myPour,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHallPeek$plan extends _is.UndefinedSentinel
    implements _ipaifbkf.Plan {
  const _UndefinedHallPeek$plan();
}

class _HallPeekImpl extends HallPeek {
  _HallPeekImpl({
    required int n,
    required List<int> people,
    _i5289tap.Phase? phase,
    int? startedMs,
    int? endsMs,
    required int silent,
    required bool done,
    _ipaifbkf.Plan? plan,
    required int pours,
    int? warmth,
    int? myPour,
  }) : super._(
         n: n,
         people: people,
         phase: phase,
         startedMs: startedMs,
         endsMs: endsMs,
         silent: silent,
         done: done,
         plan: plan,
         pours: pours,
         warmth: warmth,
         myPour: myPour,
       );

  /// Returns a shallow copy of this [HallPeek]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HallPeek copyWith({
    int? n,
    List<int>? people,
    Object? phase = _Undefined,
    Object? startedMs = _Undefined,
    Object? endsMs = _Undefined,
    int? silent,
    bool? done,
    _ipaifbkf.Plan? plan = const _UndefinedHallPeek$plan(),
    int? pours,
    Object? warmth = _Undefined,
    Object? myPour = _Undefined,
  }) {
    return HallPeek(
      n: n ?? this.n,
      people: people ?? this.people.map((e0) => e0).toList(),
      phase: phase is _i5289tap.Phase? ? phase : this.phase,
      startedMs: startedMs is int? ? startedMs : this.startedMs,
      endsMs: endsMs is int? ? endsMs : this.endsMs,
      silent: silent ?? this.silent,
      done: done ?? this.done,
      plan: plan is _is.UndefinedSentinel ? this.plan?.copyWith() : plan,
      pours: pours ?? this.pours,
      warmth: warmth is int? ? warmth : this.warmth,
      myPour: myPour is int? ? myPour : this.myPour,
    );
  }
}
