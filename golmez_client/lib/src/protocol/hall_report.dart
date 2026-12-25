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

abstract class HallReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HallReport._({
    required this.people,
    required this.chits,
    required this.used,
    required this.spoke,
    this.score,
    required this.even,
    required this.kinds,
  });

  factory HallReport({
    required int people,
    required int chits,
    required int used,
    required int spoke,
    int? score,
    required List<int?> even,
    required Map<String, int> kinds,
  }) = _HallReportImpl;

  factory HallReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return HallReport(
      people: jsonSerialization['people'] as int,
      chits: jsonSerialization['chits'] as int,
      used: jsonSerialization['used'] as int,
      spoke: jsonSerialization['spoke'] as int,
      score: jsonSerialization['score'] as int?,
      even: _i3xxop22.Protocol().deserialize<List<int?>>(
        jsonSerialization['even'],
      ),
      kinds: _i3xxop22.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['kinds'],
      ),
    );
  }

  int people;

  int chits;

  int used;

  int spoke;

  int? score;

  /// For each table, 100 when everyone took as many turns. Null without a plan.
  List<int?> even;

  Map<String, int> kinds;

  /// Returns a shallow copy of this [HallReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HallReport copyWith({
    int? people,
    int? chits,
    int? used,
    int? spoke,
    int? score,
    List<int?>? even,
    Map<String, int>? kinds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HallReport',
      'people': people,
      'chits': chits,
      'used': used,
      'spoke': spoke,
      if (score != null) 'score': score,
      'even': even.toJson(),
      'kinds': kinds.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HallReport',
      'people': people,
      'chits': chits,
      'used': used,
      'spoke': spoke,
      if (score != null) 'score': score,
      'even': even.toJson(),
      'kinds': kinds.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HallReportImpl extends HallReport {
  _HallReportImpl({
    required int people,
    required int chits,
    required int used,
    required int spoke,
    int? score,
    required List<int?> even,
    required Map<String, int> kinds,
  }) : super._(
         people: people,
         chits: chits,
         used: used,
         spoke: spoke,
         score: score,
         even: even,
         kinds: kinds,
       );

  /// Returns a shallow copy of this [HallReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HallReport copyWith({
    int? people,
    int? chits,
    int? used,
    int? spoke,
    Object? score = _Undefined,
    List<int?>? even,
    Map<String, int>? kinds,
  }) {
    return HallReport(
      people: people ?? this.people,
      chits: chits ?? this.chits,
      used: used ?? this.used,
      spoke: spoke ?? this.spoke,
      score: score is int? ? score : this.score,
      even: even ?? this.even.map((e0) => e0).toList(),
      kinds:
          kinds ??
          this.kinds.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
