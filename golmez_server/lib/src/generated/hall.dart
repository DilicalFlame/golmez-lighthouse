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
import 'hall_seat.dart' as _ima82y7p;
import 'hall_stage.dart' as _iu59noo7;
import 'pace.dart' as _i26a4ops;
import 'topic_card.dart' as _ix72jbte;

abstract class Hall implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Hall._({
    this.id,
    required this.code,
    required this.hostId,
    required this.topic,
    required this.pace,
    required this.stage,
    required this.people,
    required this.sittings,
    required this.pours,
    this.message,
    this.startsAt,
    this.expected,
    bool? swapped,
    DateTime? createdAt,
    this.closedAt,
  }) : swapped = swapped ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Hall({
    int? id,
    required String code,
    required int hostId,
    required _ix72jbte.TopicCard topic,
    required _i26a4ops.Pace pace,
    required _iu59noo7.HallStage stage,
    required List<_ima82y7p.HallSeat> people,
    required List<int> sittings,
    required Map<String, int> pours,
    String? message,
    DateTime? startsAt,
    int? expected,
    bool? swapped,
    DateTime? createdAt,
    DateTime? closedAt,
  }) = _HallImpl;

  factory Hall.fromJson(Map<String, dynamic> jsonSerialization) {
    return Hall(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      hostId: jsonSerialization['hostId'] as int,
      topic: _iz5htk8q.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['topic'],
      ),
      pace: _i26a4ops.Pace.fromJson((jsonSerialization['pace'] as String)),
      stage: _iu59noo7.HallStage.fromJson(
        (jsonSerialization['stage'] as String),
      ),
      people: _iz5htk8q.Protocol().deserialize<List<_ima82y7p.HallSeat>>(
        jsonSerialization['people'],
      ),
      sittings: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['sittings'],
      ),
      pours: _iz5htk8q.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['pours'],
      ),
      message: jsonSerialization['message'] as String?,
      startsAt: jsonSerialization['startsAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startsAt']),
      expected: jsonSerialization['expected'] as int?,
      swapped: jsonSerialization['swapped'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['swapped']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
    );
  }

  static final t = HallTable();

  static const db = HallRepository._();

  @override
  int? id;

  String code;

  int hostId;

  _ix72jbte.TopicCard topic;

  _i26a4ops.Pace pace;

  _iu59noo7.HallStage stage;

  List<_ima82y7p.HallSeat> people;

  /// One sitting for each table; 0 until somebody sits down there.
  List<int> sittings;

  /// Who poured what for which table, as "player:table". Forgotten with the hall.
  Map<String, int> pours;

  String? message;

  /// Set when the hall was planned ahead.
  DateTime? startsAt;

  int? expected;

  /// Relay: half made plans have moved to the next table.
  bool swapped;

  DateTime createdAt;

  DateTime? closedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Hall]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Hall copyWith({
    int? id,
    String? code,
    int? hostId,
    _ix72jbte.TopicCard? topic,
    _i26a4ops.Pace? pace,
    _iu59noo7.HallStage? stage,
    List<_ima82y7p.HallSeat>? people,
    List<int>? sittings,
    Map<String, int>? pours,
    String? message,
    DateTime? startsAt = const _is.$UndefinedDateTime(),
    int? expected,
    bool? swapped,
    DateTime? createdAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Hall',
      if (id != null) 'id': id,
      'code': code,
      'hostId': hostId,
      'topic': topic.toJson(),
      'pace': pace.toJson(),
      'stage': stage.toJson(),
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'sittings': sittings.toJson(),
      'pours': pours.toJson(),
      if (message != null) 'message': message,
      if (startsAt != null) 'startsAt': startsAt?.toJson(),
      if (expected != null) 'expected': expected,
      'swapped': swapped,
      'createdAt': createdAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static HallInclude include() {
    return HallInclude._();
  }

  static HallIncludeList includeList({
    _is.WhereExpressionBuilder<HallTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    HallInclude? include,
  }) {
    return HallIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HallImpl extends Hall {
  _HallImpl({
    int? id,
    required String code,
    required int hostId,
    required _ix72jbte.TopicCard topic,
    required _i26a4ops.Pace pace,
    required _iu59noo7.HallStage stage,
    required List<_ima82y7p.HallSeat> people,
    required List<int> sittings,
    required Map<String, int> pours,
    String? message,
    DateTime? startsAt,
    int? expected,
    bool? swapped,
    DateTime? createdAt,
    DateTime? closedAt,
  }) : super._(
         id: id,
         code: code,
         hostId: hostId,
         topic: topic,
         pace: pace,
         stage: stage,
         people: people,
         sittings: sittings,
         pours: pours,
         message: message,
         startsAt: startsAt,
         expected: expected,
         swapped: swapped,
         createdAt: createdAt,
         closedAt: closedAt,
       );

  /// Returns a shallow copy of this [Hall]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Hall copyWith({
    Object? id = _Undefined,
    String? code,
    int? hostId,
    _ix72jbte.TopicCard? topic,
    _i26a4ops.Pace? pace,
    _iu59noo7.HallStage? stage,
    List<_ima82y7p.HallSeat>? people,
    List<int>? sittings,
    Map<String, int>? pours,
    Object? message = _Undefined,
    DateTime? startsAt = const _is.$UndefinedDateTime(),
    Object? expected = _Undefined,
    bool? swapped,
    DateTime? createdAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  }) {
    return Hall(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostId: hostId ?? this.hostId,
      topic: topic ?? this.topic.copyWith(),
      pace: pace ?? this.pace,
      stage: stage ?? this.stage,
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      sittings: sittings ?? this.sittings.map((e0) => e0).toList(),
      pours:
          pours ??
          this.pours.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      message: message is String? ? message : this.message,
      startsAt: startsAt is _is.UndefinedSentinel ? this.startsAt : startsAt,
      expected: expected is int? ? expected : this.expected,
      swapped: swapped ?? this.swapped,
      createdAt: createdAt ?? this.createdAt,
      closedAt: closedAt is _is.UndefinedSentinel ? this.closedAt : closedAt,
    );
  }
}

class HallUpdateTable extends _is.UpdateTable<HallTable> {
  HallUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<int, int> hostId(int value) => _is.ColumnValue(
    table.hostId,
    value,
  );

  _is.ColumnValue<_ix72jbte.TopicCard, _ix72jbte.TopicCard> topic(
    _ix72jbte.TopicCard value,
  ) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<_i26a4ops.Pace, _i26a4ops.Pace> pace(_i26a4ops.Pace value) =>
      _is.ColumnValue(
        table.pace,
        value,
      );

  _is.ColumnValue<_iu59noo7.HallStage, _iu59noo7.HallStage> stage(
    _iu59noo7.HallStage value,
  ) => _is.ColumnValue(
    table.stage,
    value,
  );

  _is.ColumnValue<List<_ima82y7p.HallSeat>, List<_ima82y7p.HallSeat>> people(
    List<_ima82y7p.HallSeat> value,
  ) => _is.ColumnValue(
    table.people,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> sittings(List<int> value) =>
      _is.ColumnValue(
        table.sittings,
        value,
      );

  _is.ColumnValue<Map<String, int>, Map<String, int>> pours(
    Map<String, int> value,
  ) => _is.ColumnValue(
    table.pours,
    value,
  );

  _is.ColumnValue<String, String> message(String? value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startsAt(DateTime? value) =>
      _is.ColumnValue(
        table.startsAt,
        value,
      );

  _is.ColumnValue<int, int> expected(int? value) => _is.ColumnValue(
    table.expected,
    value,
  );

  _is.ColumnValue<bool, bool> swapped(bool value) => _is.ColumnValue(
    table.swapped,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> closedAt(DateTime? value) =>
      _is.ColumnValue(
        table.closedAt,
        value,
      );
}

class HallTable extends _is.Table<int?> {
  HallTable({super.tableRelation}) : super(tableName: 'hall') {
    updateTable = HallUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    hostId = _is.ColumnInt(
      'hostId',
      this,
    );
    topic = _is.ColumnSerializable<_ix72jbte.TopicCard>(
      'topic',
      this,
    );
    pace = _is.ColumnEnum(
      'pace',
      this,
      _is.EnumSerialization.byName,
    );
    stage = _is.ColumnEnum(
      'stage',
      this,
      _is.EnumSerialization.byName,
    );
    people = _is.ColumnSerializable<List<_ima82y7p.HallSeat>>(
      'people',
      this,
    );
    sittings = _is.ColumnSerializable<List<int>>(
      'sittings',
      this,
    );
    pours = _is.ColumnSerializable<Map<String, int>>(
      'pours',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    startsAt = _is.ColumnDateTime(
      'startsAt',
      this,
    );
    expected = _is.ColumnInt(
      'expected',
      this,
    );
    swapped = _is.ColumnBool(
      'swapped',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    closedAt = _is.ColumnDateTime(
      'closedAt',
      this,
    );
  }

  late final HallUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnInt hostId;

  late final _is.ColumnSerializable<_ix72jbte.TopicCard> topic;

  late final _is.ColumnEnum<_i26a4ops.Pace> pace;

  late final _is.ColumnEnum<_iu59noo7.HallStage> stage;

  late final _is.ColumnSerializable<List<_ima82y7p.HallSeat>> people;

  /// One sitting for each table; 0 until somebody sits down there.
  late final _is.ColumnSerializable<List<int>> sittings;

  /// Who poured what for which table, as "player:table". Forgotten with the hall.
  late final _is.ColumnSerializable<Map<String, int>> pours;

  late final _is.ColumnString message;

  /// Set when the hall was planned ahead.
  late final _is.ColumnDateTime startsAt;

  late final _is.ColumnInt expected;

  /// Relay: half made plans have moved to the next table.
  late final _is.ColumnBool swapped;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime closedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    hostId,
    topic,
    pace,
    stage,
    people,
    sittings,
    pours,
    message,
    startsAt,
    expected,
    swapped,
    createdAt,
    closedAt,
  ];
}

class HallInclude extends _is.IncludeObject {
  HallInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Hall.t;
}

class HallIncludeList extends _is.IncludeList {
  HallIncludeList._({
    _is.WhereExpressionBuilder<HallTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Hall.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Hall.t;
}

class HallRepository {
  const HallRepository._();

  /// Returns a list of [Hall]s matching the given query parameters.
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
  Future<List<Hall>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HallTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Hall>(
      where: where?.call(Hall.t),
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Hall]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Hall.t`.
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
  _ida.Stream<List<Hall>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HallTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Hall>(
      where: where?.call(Hall.t),
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Hall] matching the given query parameters.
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
  Future<Hall?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HallTable>? where,
    int? offset,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Hall>(
      where: where?.call(Hall.t),
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Hall] by its [id] or null if no such row exists.
  Future<Hall?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Hall>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Hall]s in the list and returns the inserted rows.
  ///
  /// The returned [Hall]s will have their `id` fields set.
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
  Future<List<Hall>> insert(
    _is.DatabaseSession session,
    List<Hall> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Hall>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Hall] and returns the inserted row.
  ///
  /// The returned [Hall] will have its `id` field set.
  Future<Hall> insertRow(
    _is.DatabaseSession session,
    Hall row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Hall>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Hall]s in the list and returns the resulting rows.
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
  /// The returned [Hall]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Hall>> upsert(
    _is.DatabaseSession session,
    List<Hall> rows, {
    required _is.ColumnSelections<HallTable> conflictColumns,
    _is.ColumnSelections<HallTable>? updateColumns,
    _is.WhereExpressionBuilder<HallTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Hall>(
      rows,
      conflictColumns: conflictColumns(Hall.t),
      updateColumns: updateColumns?.call(Hall.t),
      updateWhere: updateWhere?.call(Hall.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Hall] and returns the resulting row.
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
  /// The returned [Hall] will have its `id` field set.
  Future<Hall?> upsertRow(
    _is.DatabaseSession session,
    Hall row, {
    required _is.ColumnSelections<HallTable> conflictColumns,
    _is.ColumnSelections<HallTable>? updateColumns,
    _is.WhereExpressionBuilder<HallTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Hall>(
      row,
      conflictColumns: conflictColumns(Hall.t),
      updateColumns: updateColumns?.call(Hall.t),
      updateWhere: updateWhere?.call(Hall.t),
      transaction: transaction,
    );
  }

  /// Updates all [Hall]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Hall>> update(
    _is.DatabaseSession session,
    List<Hall> rows, {
    _is.ColumnSelections<HallTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Hall>(
      rows,
      columns: columns?.call(Hall.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Hall]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Hall> updateRow(
    _is.DatabaseSession session,
    Hall row, {
    _is.ColumnSelections<HallTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Hall>(
      row,
      columns: columns?.call(Hall.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Hall] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Hall?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HallUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Hall>(
      id,
      columnValues: columnValues(Hall.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Hall]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Hall>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HallUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HallTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Hall>(
      columnValues: columnValues(Hall.t.updateTable),
      where: where(Hall.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Hall]s in the list and returns the deleted rows.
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
  Future<List<Hall>> delete(
    _is.DatabaseSession session,
    List<Hall> rows, {
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Hall>(
      rows,
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Hall].
  Future<Hall> deleteRow(
    _is.DatabaseSession session,
    Hall row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Hall>(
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
  Future<List<Hall>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HallTable> where,
    _is.OrderByBuilder<HallTable>? orderBy,
    _is.OrderByListBuilder<HallTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Hall>(
      where: where(Hall.t),
      orderBy: orderBy?.call(Hall.t),
      orderByList: orderByList?.call(Hall.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HallTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Hall>(
      where: where?.call(Hall.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Hall] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HallTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Hall>(
      where: where(Hall.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
