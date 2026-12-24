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
import 'remark.dart' as _in40g5uj;

abstract class Verdict
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Verdict._({
    required this.works,
    required this.complete,
    required this.fair,
    required this.effort,
    required this.fresh,
    required this.risks,
    required this.score,
    required this.stars,
    this.best,
    this.weakest,
    required this.missingPeople,
    required this.question,
    required this.line,
    required this.readings,
    required this.millis,
    bool? standIn,
  }) : standIn = standIn ?? false;

  factory Verdict({
    required int works,
    required int complete,
    required int fair,
    required int effort,
    required int fresh,
    required int risks,
    required int score,
    required int stars,
    _in40g5uj.Remark? best,
    _in40g5uj.Remark? weakest,
    required List<String> missingPeople,
    required String question,
    required String line,
    required int readings,
    required int millis,
    bool? standIn,
  }) = _VerdictImpl;

  factory Verdict.fromJson(Map<String, dynamic> jsonSerialization) {
    return Verdict(
      works: jsonSerialization['works'] as int,
      complete: jsonSerialization['complete'] as int,
      fair: jsonSerialization['fair'] as int,
      effort: jsonSerialization['effort'] as int,
      fresh: jsonSerialization['fresh'] as int,
      risks: jsonSerialization['risks'] as int,
      score: jsonSerialization['score'] as int,
      stars: jsonSerialization['stars'] as int,
      best: jsonSerialization['best'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_in40g5uj.Remark>(
              jsonSerialization['best'],
            ),
      weakest: jsonSerialization['weakest'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_in40g5uj.Remark>(
              jsonSerialization['weakest'],
            ),
      missingPeople: _i3xxop22.Protocol().deserialize<List<String>>(
        jsonSerialization['missingPeople'],
      ),
      question: jsonSerialization['question'] as String,
      line: jsonSerialization['line'] as String,
      readings: jsonSerialization['readings'] as int,
      millis: jsonSerialization['millis'] as int,
      standIn: jsonSerialization['standIn'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['standIn']),
    );
  }

  int works;

  int complete;

  int fair;

  int effort;

  int fresh;

  int risks;

  int score;

  int stars;

  _in40g5uj.Remark? best;

  _in40g5uj.Remark? weakest;

  List<String> missingPeople;

  String question;

  String line;

  int readings;

  int millis;

  bool standIn;

  /// Returns a shallow copy of this [Verdict]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Verdict copyWith({
    int? works,
    int? complete,
    int? fair,
    int? effort,
    int? fresh,
    int? risks,
    int? score,
    int? stars,
    _in40g5uj.Remark? best = const _UndefinedVerdict$best(),
    _in40g5uj.Remark? weakest = const _UndefinedVerdict$best(),
    List<String>? missingPeople,
    String? question,
    String? line,
    int? readings,
    int? millis,
    bool? standIn,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Verdict',
      'works': works,
      'complete': complete,
      'fair': fair,
      'effort': effort,
      'fresh': fresh,
      'risks': risks,
      'score': score,
      'stars': stars,
      if (best != null) 'best': best?.toJson(),
      if (weakest != null) 'weakest': weakest?.toJson(),
      'missingPeople': missingPeople.toJson(),
      'question': question,
      'line': line,
      'readings': readings,
      'millis': millis,
      'standIn': standIn,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Verdict',
      'works': works,
      'complete': complete,
      'fair': fair,
      'effort': effort,
      'fresh': fresh,
      'risks': risks,
      'score': score,
      'stars': stars,
      if (best != null) 'best': best?.toJsonForProtocol(),
      if (weakest != null) 'weakest': weakest?.toJsonForProtocol(),
      'missingPeople': missingPeople.toJson(),
      'question': question,
      'line': line,
      'readings': readings,
      'millis': millis,
      'standIn': standIn,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedVerdict$best extends _isc.UndefinedSentinel
    implements _in40g5uj.Remark {
  const _UndefinedVerdict$best();
}

class _VerdictImpl extends Verdict {
  _VerdictImpl({
    required int works,
    required int complete,
    required int fair,
    required int effort,
    required int fresh,
    required int risks,
    required int score,
    required int stars,
    _in40g5uj.Remark? best,
    _in40g5uj.Remark? weakest,
    required List<String> missingPeople,
    required String question,
    required String line,
    required int readings,
    required int millis,
    bool? standIn,
  }) : super._(
         works: works,
         complete: complete,
         fair: fair,
         effort: effort,
         fresh: fresh,
         risks: risks,
         score: score,
         stars: stars,
         best: best,
         weakest: weakest,
         missingPeople: missingPeople,
         question: question,
         line: line,
         readings: readings,
         millis: millis,
         standIn: standIn,
       );

  /// Returns a shallow copy of this [Verdict]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Verdict copyWith({
    int? works,
    int? complete,
    int? fair,
    int? effort,
    int? fresh,
    int? risks,
    int? score,
    int? stars,
    _in40g5uj.Remark? best = const _UndefinedVerdict$best(),
    _in40g5uj.Remark? weakest = const _UndefinedVerdict$best(),
    List<String>? missingPeople,
    String? question,
    String? line,
    int? readings,
    int? millis,
    bool? standIn,
  }) {
    return Verdict(
      works: works ?? this.works,
      complete: complete ?? this.complete,
      fair: fair ?? this.fair,
      effort: effort ?? this.effort,
      fresh: fresh ?? this.fresh,
      risks: risks ?? this.risks,
      score: score ?? this.score,
      stars: stars ?? this.stars,
      best: best is _isc.UndefinedSentinel ? this.best?.copyWith() : best,
      weakest: weakest is _isc.UndefinedSentinel
          ? this.weakest?.copyWith()
          : weakest,
      missingPeople:
          missingPeople ?? this.missingPeople.map((e0) => e0).toList(),
      question: question ?? this.question,
      line: line ?? this.line,
      readings: readings ?? this.readings,
      millis: millis ?? this.millis,
      standIn: standIn ?? this.standIn,
    );
  }
}
