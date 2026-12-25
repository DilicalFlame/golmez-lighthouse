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
import 'chit_view.dart' as _ijitp6s4;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;
import 'points_view.dart' as _itwnp3r6;
import 'seat_view.dart' as _i0nmdhhy;
import 'topic_card.dart' as _ix72jbte;
import 'verdict.dart' as _iau63l5f;

abstract class Plan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Plan._({
    this.id,
    required this.sittingId,
    required this.title,
    required this.topic,
    required this.shape,
    required this.pieces,
    required this.chits,
    required this.people,
    required this.points,
    required this.asText,
    required this.sealed,
    required this.agreedByAll,
    this.verdict,
    this.score,
    int? stars,
    this.worked,
    this.remakeOf,
    this.consents,
    bool? shown,
    bool? hideNames,
    this.shownAt,
    bool? waiting,
    bool? cleared,
    bool? wordsGone,
    DateTime? createdAt,
  }) : stars = stars ?? 0,
       shown = shown ?? false,
       hideNames = hideNames ?? true,
       waiting = waiting ?? false,
       cleared = cleared ?? false,
       wordsGone = wordsGone ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Plan({
    int? id,
    required int sittingId,
    required String title,
    required _ix72jbte.TopicCard topic,
    required _isaxhi7j.PlanShape shape,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_ijitp6s4.ChitView> chits,
    required List<_i0nmdhhy.SeatView> people,
    required List<_itwnp3r6.PointsView> points,
    required String asText,
    required bool sealed,
    required bool agreedByAll,
    _iau63l5f.Verdict? verdict,
    int? score,
    int? stars,
    String? worked,
    int? remakeOf,
    List<int>? consents,
    bool? shown,
    bool? hideNames,
    DateTime? shownAt,
    bool? waiting,
    bool? cleared,
    bool? wordsGone,
    DateTime? createdAt,
  }) = _PlanImpl;

  factory Plan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Plan(
      id: jsonSerialization['id'] as int?,
      sittingId: jsonSerialization['sittingId'] as int,
      title: jsonSerialization['title'] as String,
      topic: _i3xxop22.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['topic'],
      ),
      shape: _isaxhi7j.PlanShape.fromJson(
        (jsonSerialization['shape'] as String),
      ),
      pieces: _i3xxop22.Protocol().deserialize<List<_is1x1ljm.PlanPiece>>(
        jsonSerialization['pieces'],
      ),
      chits: _i3xxop22.Protocol().deserialize<List<_ijitp6s4.ChitView>>(
        jsonSerialization['chits'],
      ),
      people: _i3xxop22.Protocol().deserialize<List<_i0nmdhhy.SeatView>>(
        jsonSerialization['people'],
      ),
      points: _i3xxop22.Protocol().deserialize<List<_itwnp3r6.PointsView>>(
        jsonSerialization['points'],
      ),
      asText: jsonSerialization['asText'] as String,
      sealed: _isc.BoolJsonExtension.fromJson(jsonSerialization['sealed']),
      agreedByAll: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['agreedByAll'],
      ),
      verdict: jsonSerialization['verdict'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<_iau63l5f.Verdict>(
              jsonSerialization['verdict'],
            ),
      score: jsonSerialization['score'] as int?,
      stars: jsonSerialization['stars'] as int?,
      worked: jsonSerialization['worked'] as String?,
      remakeOf: jsonSerialization['remakeOf'] as int?,
      consents: jsonSerialization['consents'] == null
          ? null
          : _i3xxop22.Protocol().deserialize<List<int>>(
              jsonSerialization['consents'],
            ),
      shown: jsonSerialization['shown'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['shown']),
      hideNames: jsonSerialization['hideNames'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['hideNames']),
      shownAt: jsonSerialization['shownAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['shownAt']),
      waiting: jsonSerialization['waiting'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['waiting']),
      cleared: jsonSerialization['cleared'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['cleared']),
      wordsGone: jsonSerialization['wordsGone'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['wordsGone']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sittingId;

  String title;

  _ix72jbte.TopicCard topic;

  _isaxhi7j.PlanShape shape;

  List<_is1x1ljm.PlanPiece> pieces;

  List<_ijitp6s4.ChitView> chits;

  List<_i0nmdhhy.SeatView> people;

  List<_itwnp3r6.PointsView> points;

  String asText;

  bool sealed;

  bool agreedByAll;

  _iau63l5f.Verdict? verdict;

  int? score;

  int stars;

  String? worked;

  int? remakeOf;

  /// Who agreed to show it to everyone. It is public when all of them have.
  List<int>? consents;

  bool shown;

  bool hideNames;

  /// When it became public.
  DateTime? shownAt;

  /// A World plan that everyone agreed to show waits until a keeper has read it.
  bool waiting;

  bool cleared;

  /// The words were deleted, thirty days on or because nobody wanted them kept.
  bool wordsGone;

  DateTime createdAt;

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Plan copyWith({
    int? id,
    int? sittingId,
    String? title,
    _ix72jbte.TopicCard? topic,
    _isaxhi7j.PlanShape? shape,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_ijitp6s4.ChitView>? chits,
    List<_i0nmdhhy.SeatView>? people,
    List<_itwnp3r6.PointsView>? points,
    String? asText,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedPlan$verdict(),
    int? score,
    int? stars,
    String? worked,
    int? remakeOf,
    List<int>? consents = const _isc.$UndefinedList<int>(),
    bool? shown,
    bool? hideNames,
    DateTime? shownAt = const _isc.$UndefinedDateTime(),
    bool? waiting,
    bool? cleared,
    bool? wordsGone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'sittingId': sittingId,
      'title': title,
      'topic': topic.toJson(),
      'shape': shape.toJson(),
      'pieces': pieces.toJson(valueToJson: (v) => v.toJson()),
      'chits': chits.toJson(valueToJson: (v) => v.toJson()),
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'points': points.toJson(valueToJson: (v) => v.toJson()),
      'asText': asText,
      'sealed': sealed,
      'agreedByAll': agreedByAll,
      if (verdict != null) 'verdict': verdict?.toJson(),
      if (score != null) 'score': score,
      'stars': stars,
      if (worked != null) 'worked': worked,
      if (remakeOf != null) 'remakeOf': remakeOf,
      if (consents != null) 'consents': consents?.toJson(),
      'shown': shown,
      'hideNames': hideNames,
      if (shownAt != null) 'shownAt': shownAt?.toJson(),
      'waiting': waiting,
      'cleared': cleared,
      'wordsGone': wordsGone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Plan',
      if (id != null) 'id': id,
      'sittingId': sittingId,
      'title': title,
      'topic': topic.toJsonForProtocol(),
      'shape': shape.toJson(),
      'pieces': pieces.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'chits': chits.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'asText': asText,
      'sealed': sealed,
      'agreedByAll': agreedByAll,
      if (verdict != null) 'verdict': verdict?.toJsonForProtocol(),
      if (score != null) 'score': score,
      'stars': stars,
      if (worked != null) 'worked': worked,
      if (remakeOf != null) 'remakeOf': remakeOf,
      if (consents != null) 'consents': consents?.toJson(),
      'shown': shown,
      'hideNames': hideNames,
      if (shownAt != null) 'shownAt': shownAt?.toJson(),
      'waiting': waiting,
      'cleared': cleared,
      'wordsGone': wordsGone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPlan$verdict extends _isc.UndefinedSentinel
    implements _iau63l5f.Verdict {
  const _UndefinedPlan$verdict();
}

class _PlanImpl extends Plan {
  _PlanImpl({
    int? id,
    required int sittingId,
    required String title,
    required _ix72jbte.TopicCard topic,
    required _isaxhi7j.PlanShape shape,
    required List<_is1x1ljm.PlanPiece> pieces,
    required List<_ijitp6s4.ChitView> chits,
    required List<_i0nmdhhy.SeatView> people,
    required List<_itwnp3r6.PointsView> points,
    required String asText,
    required bool sealed,
    required bool agreedByAll,
    _iau63l5f.Verdict? verdict,
    int? score,
    int? stars,
    String? worked,
    int? remakeOf,
    List<int>? consents,
    bool? shown,
    bool? hideNames,
    DateTime? shownAt,
    bool? waiting,
    bool? cleared,
    bool? wordsGone,
    DateTime? createdAt,
  }) : super._(
         id: id,
         sittingId: sittingId,
         title: title,
         topic: topic,
         shape: shape,
         pieces: pieces,
         chits: chits,
         people: people,
         points: points,
         asText: asText,
         sealed: sealed,
         agreedByAll: agreedByAll,
         verdict: verdict,
         score: score,
         stars: stars,
         worked: worked,
         remakeOf: remakeOf,
         consents: consents,
         shown: shown,
         hideNames: hideNames,
         shownAt: shownAt,
         waiting: waiting,
         cleared: cleared,
         wordsGone: wordsGone,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Plan copyWith({
    Object? id = _Undefined,
    int? sittingId,
    String? title,
    _ix72jbte.TopicCard? topic,
    _isaxhi7j.PlanShape? shape,
    List<_is1x1ljm.PlanPiece>? pieces,
    List<_ijitp6s4.ChitView>? chits,
    List<_i0nmdhhy.SeatView>? people,
    List<_itwnp3r6.PointsView>? points,
    String? asText,
    bool? sealed,
    bool? agreedByAll,
    _iau63l5f.Verdict? verdict = const _UndefinedPlan$verdict(),
    Object? score = _Undefined,
    int? stars,
    Object? worked = _Undefined,
    Object? remakeOf = _Undefined,
    List<int>? consents = const _isc.$UndefinedList<int>(),
    bool? shown,
    bool? hideNames,
    DateTime? shownAt = const _isc.$UndefinedDateTime(),
    bool? waiting,
    bool? cleared,
    bool? wordsGone,
    DateTime? createdAt,
  }) {
    return Plan(
      id: id is int? ? id : this.id,
      sittingId: sittingId ?? this.sittingId,
      title: title ?? this.title,
      topic: topic ?? this.topic.copyWith(),
      shape: shape ?? this.shape,
      pieces: pieces ?? this.pieces.map((e0) => e0.copyWith()).toList(),
      chits: chits ?? this.chits.map((e0) => e0.copyWith()).toList(),
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
      asText: asText ?? this.asText,
      sealed: sealed ?? this.sealed,
      agreedByAll: agreedByAll ?? this.agreedByAll,
      verdict: verdict is _isc.UndefinedSentinel
          ? this.verdict?.copyWith()
          : verdict,
      score: score is int? ? score : this.score,
      stars: stars ?? this.stars,
      worked: worked is String? ? worked : this.worked,
      remakeOf: remakeOf is int? ? remakeOf : this.remakeOf,
      consents: consents is _isc.UndefinedSentinel
          ? this.consents?.map((e0) => e0).toList()
          : consents,
      shown: shown ?? this.shown,
      hideNames: hideNames ?? this.hideNames,
      shownAt: shownAt is _isc.UndefinedSentinel ? this.shownAt : shownAt,
      waiting: waiting ?? this.waiting,
      cleared: cleared ?? this.cleared,
      wordsGone: wordsGone ?? this.wordsGone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
