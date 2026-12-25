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
import 'dart:async' as _ida;
import 'package:golmez_server/src/generated/protocol.dart' as _iz5htk8q;
import 'package:serverpod/serverpod.dart' as _is;
import 'chit_view.dart' as _ijitp6s4;
import 'plan_piece.dart' as _is1x1ljm;
import 'plan_shape.dart' as _isaxhi7j;
import 'points_view.dart' as _itwnp3r6;
import 'seat_view.dart' as _i0nmdhhy;
import 'topic_card.dart' as _ix72jbte;
import 'verdict.dart' as _iau63l5f;

abstract class Plan implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      topic: _iz5htk8q.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['topic'],
      ),
      shape: _isaxhi7j.PlanShape.fromJson(
        (jsonSerialization['shape'] as String),
      ),
      pieces: _iz5htk8q.Protocol().deserialize<List<_is1x1ljm.PlanPiece>>(
        jsonSerialization['pieces'],
      ),
      chits: _iz5htk8q.Protocol().deserialize<List<_ijitp6s4.ChitView>>(
        jsonSerialization['chits'],
      ),
      people: _iz5htk8q.Protocol().deserialize<List<_i0nmdhhy.SeatView>>(
        jsonSerialization['people'],
      ),
      points: _iz5htk8q.Protocol().deserialize<List<_itwnp3r6.PointsView>>(
        jsonSerialization['points'],
      ),
      asText: jsonSerialization['asText'] as String,
      sealed: _is.BoolJsonExtension.fromJson(jsonSerialization['sealed']),
      agreedByAll: _is.BoolJsonExtension.fromJson(
        jsonSerialization['agreedByAll'],
      ),
      verdict: jsonSerialization['verdict'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<_iau63l5f.Verdict>(
              jsonSerialization['verdict'],
            ),
      score: jsonSerialization['score'] as int?,
      stars: jsonSerialization['stars'] as int?,
      worked: jsonSerialization['worked'] as String?,
      remakeOf: jsonSerialization['remakeOf'] as int?,
      consents: jsonSerialization['consents'] == null
          ? null
          : _iz5htk8q.Protocol().deserialize<List<int>>(
              jsonSerialization['consents'],
            ),
      shown: jsonSerialization['shown'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['shown']),
      hideNames: jsonSerialization['hideNames'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['hideNames']),
      shownAt: jsonSerialization['shownAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['shownAt']),
      waiting: jsonSerialization['waiting'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['waiting']),
      cleared: jsonSerialization['cleared'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['cleared']),
      wordsGone: jsonSerialization['wordsGone'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['wordsGone']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PlanTable();

  static const db = PlanRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Plan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    List<int>? consents = const _is.$UndefinedList<int>(),
    bool? shown,
    bool? hideNames,
    DateTime? shownAt = const _is.$UndefinedDateTime(),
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

  static PlanInclude include() {
    return PlanInclude._();
  }

  static PlanIncludeList includeList({
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    PlanInclude? include,
  }) {
    return PlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPlan$verdict extends _is.UndefinedSentinel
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
  @_is.useResult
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
    List<int>? consents = const _is.$UndefinedList<int>(),
    bool? shown,
    bool? hideNames,
    DateTime? shownAt = const _is.$UndefinedDateTime(),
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
      verdict: verdict is _is.UndefinedSentinel
          ? this.verdict?.copyWith()
          : verdict,
      score: score is int? ? score : this.score,
      stars: stars ?? this.stars,
      worked: worked is String? ? worked : this.worked,
      remakeOf: remakeOf is int? ? remakeOf : this.remakeOf,
      consents: consents is _is.UndefinedSentinel
          ? this.consents?.map((e0) => e0).toList()
          : consents,
      shown: shown ?? this.shown,
      hideNames: hideNames ?? this.hideNames,
      shownAt: shownAt is _is.UndefinedSentinel ? this.shownAt : shownAt,
      waiting: waiting ?? this.waiting,
      cleared: cleared ?? this.cleared,
      wordsGone: wordsGone ?? this.wordsGone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PlanUpdateTable extends _is.UpdateTable<PlanTable> {
  PlanUpdateTable(super.table);

  _is.ColumnValue<int, int> sittingId(int value) => _is.ColumnValue(
    table.sittingId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<_ix72jbte.TopicCard, _ix72jbte.TopicCard> topic(
    _ix72jbte.TopicCard value,
  ) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<_isaxhi7j.PlanShape, _isaxhi7j.PlanShape> shape(
    _isaxhi7j.PlanShape value,
  ) => _is.ColumnValue(
    table.shape,
    value,
  );

  _is.ColumnValue<List<_is1x1ljm.PlanPiece>, List<_is1x1ljm.PlanPiece>> pieces(
    List<_is1x1ljm.PlanPiece> value,
  ) => _is.ColumnValue(
    table.pieces,
    value,
  );

  _is.ColumnValue<List<_ijitp6s4.ChitView>, List<_ijitp6s4.ChitView>> chits(
    List<_ijitp6s4.ChitView> value,
  ) => _is.ColumnValue(
    table.chits,
    value,
  );

  _is.ColumnValue<List<_i0nmdhhy.SeatView>, List<_i0nmdhhy.SeatView>> people(
    List<_i0nmdhhy.SeatView> value,
  ) => _is.ColumnValue(
    table.people,
    value,
  );

  _is.ColumnValue<List<_itwnp3r6.PointsView>, List<_itwnp3r6.PointsView>>
  points(List<_itwnp3r6.PointsView> value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<String, String> asText(String value) => _is.ColumnValue(
    table.asText,
    value,
  );

  _is.ColumnValue<bool, bool> sealed(bool value) => _is.ColumnValue(
    table.sealed,
    value,
  );

  _is.ColumnValue<bool, bool> agreedByAll(bool value) => _is.ColumnValue(
    table.agreedByAll,
    value,
  );

  _is.ColumnValue<_iau63l5f.Verdict, _iau63l5f.Verdict> verdict(
    _iau63l5f.Verdict? value,
  ) => _is.ColumnValue(
    table.verdict,
    value,
  );

  _is.ColumnValue<int, int> score(int? value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<int, int> stars(int value) => _is.ColumnValue(
    table.stars,
    value,
  );

  _is.ColumnValue<String, String> worked(String? value) => _is.ColumnValue(
    table.worked,
    value,
  );

  _is.ColumnValue<int, int> remakeOf(int? value) => _is.ColumnValue(
    table.remakeOf,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> consents(List<int>? value) =>
      _is.ColumnValue(
        table.consents,
        value,
      );

  _is.ColumnValue<bool, bool> shown(bool value) => _is.ColumnValue(
    table.shown,
    value,
  );

  _is.ColumnValue<bool, bool> hideNames(bool value) => _is.ColumnValue(
    table.hideNames,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> shownAt(DateTime? value) =>
      _is.ColumnValue(
        table.shownAt,
        value,
      );

  _is.ColumnValue<bool, bool> waiting(bool value) => _is.ColumnValue(
    table.waiting,
    value,
  );

  _is.ColumnValue<bool, bool> cleared(bool value) => _is.ColumnValue(
    table.cleared,
    value,
  );

  _is.ColumnValue<bool, bool> wordsGone(bool value) => _is.ColumnValue(
    table.wordsGone,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PlanTable extends _is.Table<int?> {
  PlanTable({super.tableRelation}) : super(tableName: 'plan') {
    updateTable = PlanUpdateTable(this);
    sittingId = _is.ColumnInt(
      'sittingId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    topic = _is.ColumnSerializable<_ix72jbte.TopicCard>(
      'topic',
      this,
    );
    shape = _is.ColumnEnum(
      'shape',
      this,
      _is.EnumSerialization.byName,
    );
    pieces = _is.ColumnSerializable<List<_is1x1ljm.PlanPiece>>(
      'pieces',
      this,
    );
    chits = _is.ColumnSerializable<List<_ijitp6s4.ChitView>>(
      'chits',
      this,
    );
    people = _is.ColumnSerializable<List<_i0nmdhhy.SeatView>>(
      'people',
      this,
    );
    points = _is.ColumnSerializable<List<_itwnp3r6.PointsView>>(
      'points',
      this,
    );
    asText = _is.ColumnString(
      'asText',
      this,
    );
    sealed = _is.ColumnBool(
      'sealed',
      this,
    );
    agreedByAll = _is.ColumnBool(
      'agreedByAll',
      this,
    );
    verdict = _is.ColumnSerializable<_iau63l5f.Verdict>(
      'verdict',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    stars = _is.ColumnInt(
      'stars',
      this,
      hasDefault: true,
    );
    worked = _is.ColumnString(
      'worked',
      this,
    );
    remakeOf = _is.ColumnInt(
      'remakeOf',
      this,
    );
    consents = _is.ColumnSerializable<List<int>>(
      'consents',
      this,
    );
    shown = _is.ColumnBool(
      'shown',
      this,
      hasDefault: true,
    );
    hideNames = _is.ColumnBool(
      'hideNames',
      this,
      hasDefault: true,
    );
    shownAt = _is.ColumnDateTime(
      'shownAt',
      this,
    );
    waiting = _is.ColumnBool(
      'waiting',
      this,
      hasDefault: true,
    );
    cleared = _is.ColumnBool(
      'cleared',
      this,
      hasDefault: true,
    );
    wordsGone = _is.ColumnBool(
      'wordsGone',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PlanUpdateTable updateTable;

  late final _is.ColumnInt sittingId;

  late final _is.ColumnString title;

  late final _is.ColumnSerializable<_ix72jbte.TopicCard> topic;

  late final _is.ColumnEnum<_isaxhi7j.PlanShape> shape;

  late final _is.ColumnSerializable<List<_is1x1ljm.PlanPiece>> pieces;

  late final _is.ColumnSerializable<List<_ijitp6s4.ChitView>> chits;

  late final _is.ColumnSerializable<List<_i0nmdhhy.SeatView>> people;

  late final _is.ColumnSerializable<List<_itwnp3r6.PointsView>> points;

  late final _is.ColumnString asText;

  late final _is.ColumnBool sealed;

  late final _is.ColumnBool agreedByAll;

  late final _is.ColumnSerializable<_iau63l5f.Verdict> verdict;

  late final _is.ColumnInt score;

  late final _is.ColumnInt stars;

  late final _is.ColumnString worked;

  late final _is.ColumnInt remakeOf;

  /// Who agreed to show it to everyone. It is public when all of them have.
  late final _is.ColumnSerializable<List<int>> consents;

  late final _is.ColumnBool shown;

  late final _is.ColumnBool hideNames;

  /// When it became public.
  late final _is.ColumnDateTime shownAt;

  /// A World plan that everyone agreed to show waits until a keeper has read it.
  late final _is.ColumnBool waiting;

  late final _is.ColumnBool cleared;

  /// The words were deleted, thirty days on or because nobody wanted them kept.
  late final _is.ColumnBool wordsGone;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    sittingId,
    title,
    topic,
    shape,
    pieces,
    chits,
    people,
    points,
    asText,
    sealed,
    agreedByAll,
    verdict,
    score,
    stars,
    worked,
    remakeOf,
    consents,
    shown,
    hideNames,
    shownAt,
    waiting,
    cleared,
    wordsGone,
    createdAt,
  ];
}

class PlanInclude extends _is.IncludeObject {
  PlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Plan.t;
}

class PlanIncludeList extends _is.IncludeList {
  PlanIncludeList._({
    _is.WhereExpressionBuilder<PlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Plan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Plan.t;
}

class PlanRepository {
  const PlanRepository._();

  /// Returns a list of [Plan]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Plan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Plan]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Plan.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Plan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Plan] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Plan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Plan>(
      where: where?.call(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Plan] by its [id] or null if no such row exists.
  Future<Plan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Plan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Plan]s in the list and returns the inserted rows.
  ///
  /// The returned [Plan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> insert(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Plan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Plan] and returns the inserted row.
  ///
  /// The returned [Plan] will have its `id` field set.
  Future<Plan> insertRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Plan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Plan]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Plan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> upsert(
    _is.DatabaseSession session,
    List<Plan> rows, {
    required _is.ColumnSelections<PlanTable> conflictColumns,
    _is.ColumnSelections<PlanTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Plan>(
      rows,
      conflictColumns: conflictColumns(Plan.t),
      updateColumns: updateColumns?.call(Plan.t),
      updateWhere: updateWhere?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Plan] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Plan] will have its `id` field set.
  Future<Plan?> upsertRow(
    _is.DatabaseSession session,
    Plan row, {
    required _is.ColumnSelections<PlanTable> conflictColumns,
    _is.ColumnSelections<PlanTable>? updateColumns,
    _is.WhereExpressionBuilder<PlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Plan>(
      row,
      conflictColumns: conflictColumns(Plan.t),
      updateColumns: updateColumns?.call(Plan.t),
      updateWhere: updateWhere?.call(Plan.t),
      transaction: transaction,
    );
  }

  /// Updates all [Plan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> update(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.ColumnSelections<PlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Plan>(
      rows,
      columns: columns?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Plan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Plan> updateRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.ColumnSelections<PlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Plan>(
      row,
      columns: columns?.call(Plan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Plan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Plan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Plan>(
      id,
      columnValues: columnValues(Plan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Plan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Plan>(
      columnValues: columnValues(Plan.t.updateTable),
      where: where(Plan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Plan]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> delete(
    _is.DatabaseSession session,
    List<Plan> rows, {
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Plan>(
      rows,
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Plan].
  Future<Plan> deleteRow(
    _is.DatabaseSession session,
    Plan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Plan>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Plan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanTable> where,
    _is.OrderByBuilder<PlanTable>? orderBy,
    _is.OrderByListBuilder<PlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Plan>(
      where: where(Plan.t),
      orderBy: orderBy?.call(Plan.t),
      orderByList: orderByList?.call(Plan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Plan>(
      where: where?.call(Plan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Plan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Plan>(
      where: where(Plan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
