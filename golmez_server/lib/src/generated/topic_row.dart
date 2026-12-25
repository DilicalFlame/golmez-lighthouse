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
import 'topic_card.dart' as _ix72jbte;
import 'topic_state.dart' as _ipm56fv9;

abstract class TopicRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TopicRow._({
    this.id,
    required this.text,
    required this.card,
    required this.state,
    required this.approvals,
    int? plays,
    int? skips,
  }) : plays = plays ?? 0,
       skips = skips ?? 0;

  factory TopicRow({
    int? id,
    required String text,
    required _ix72jbte.TopicCard card,
    required _ipm56fv9.TopicState state,
    required List<int> approvals,
    int? plays,
    int? skips,
  }) = _TopicRowImpl;

  factory TopicRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return TopicRow(
      id: jsonSerialization['id'] as int?,
      text: jsonSerialization['text'] as String,
      card: _iz5htk8q.Protocol().deserialize<_ix72jbte.TopicCard>(
        jsonSerialization['card'],
      ),
      state: _ipm56fv9.TopicState.fromJson(
        (jsonSerialization['state'] as String),
      ),
      approvals: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['approvals'],
      ),
      plays: jsonSerialization['plays'] as int?,
      skips: jsonSerialization['skips'] as int?,
    );
  }

  static final t = TopicRowTable();

  static const db = TopicRowRepository._();

  @override
  int? id;

  String text;

  _ix72jbte.TopicCard card;

  _ipm56fv9.TopicState state;

  /// Keepers who agreed. A World topic needs two.
  List<int> approvals;

  int plays;

  int skips;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TopicRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TopicRow copyWith({
    int? id,
    String? text,
    _ix72jbte.TopicCard? card,
    _ipm56fv9.TopicState? state,
    List<int>? approvals,
    int? plays,
    int? skips,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TopicRow',
      if (id != null) 'id': id,
      'text': text,
      'card': card.toJson(),
      'state': state.toJson(),
      'approvals': approvals.toJson(),
      'plays': plays,
      'skips': skips,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TopicRow',
      if (id != null) 'id': id,
      'text': text,
      'card': card.toJsonForProtocol(),
      'state': state.toJson(),
      'approvals': approvals.toJson(),
      'plays': plays,
      'skips': skips,
    };
  }

  static TopicRowInclude include() {
    return TopicRowInclude._();
  }

  static TopicRowIncludeList includeList({
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    TopicRowInclude? include,
  }) {
    return TopicRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TopicRowImpl extends TopicRow {
  _TopicRowImpl({
    int? id,
    required String text,
    required _ix72jbte.TopicCard card,
    required _ipm56fv9.TopicState state,
    required List<int> approvals,
    int? plays,
    int? skips,
  }) : super._(
         id: id,
         text: text,
         card: card,
         state: state,
         approvals: approvals,
         plays: plays,
         skips: skips,
       );

  /// Returns a shallow copy of this [TopicRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TopicRow copyWith({
    Object? id = _Undefined,
    String? text,
    _ix72jbte.TopicCard? card,
    _ipm56fv9.TopicState? state,
    List<int>? approvals,
    int? plays,
    int? skips,
  }) {
    return TopicRow(
      id: id is int? ? id : this.id,
      text: text ?? this.text,
      card: card ?? this.card.copyWith(),
      state: state ?? this.state,
      approvals: approvals ?? this.approvals.map((e0) => e0).toList(),
      plays: plays ?? this.plays,
      skips: skips ?? this.skips,
    );
  }
}

class TopicRowUpdateTable extends _is.UpdateTable<TopicRowTable> {
  TopicRowUpdateTable(super.table);

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<_ix72jbte.TopicCard, _ix72jbte.TopicCard> card(
    _ix72jbte.TopicCard value,
  ) => _is.ColumnValue(
    table.card,
    value,
  );

  _is.ColumnValue<_ipm56fv9.TopicState, _ipm56fv9.TopicState> state(
    _ipm56fv9.TopicState value,
  ) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> approvals(List<int> value) =>
      _is.ColumnValue(
        table.approvals,
        value,
      );

  _is.ColumnValue<int, int> plays(int value) => _is.ColumnValue(
    table.plays,
    value,
  );

  _is.ColumnValue<int, int> skips(int value) => _is.ColumnValue(
    table.skips,
    value,
  );
}

class TopicRowTable extends _is.Table<int?> {
  TopicRowTable({super.tableRelation}) : super(tableName: 'topic_row') {
    updateTable = TopicRowUpdateTable(this);
    text = _is.ColumnString(
      'text',
      this,
    );
    card = _is.ColumnSerializable<_ix72jbte.TopicCard>(
      'card',
      this,
    );
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
    );
    approvals = _is.ColumnSerializable<List<int>>(
      'approvals',
      this,
    );
    plays = _is.ColumnInt(
      'plays',
      this,
      hasDefault: true,
    );
    skips = _is.ColumnInt(
      'skips',
      this,
      hasDefault: true,
    );
  }

  late final TopicRowUpdateTable updateTable;

  late final _is.ColumnString text;

  late final _is.ColumnSerializable<_ix72jbte.TopicCard> card;

  late final _is.ColumnEnum<_ipm56fv9.TopicState> state;

  /// Keepers who agreed. A World topic needs two.
  late final _is.ColumnSerializable<List<int>> approvals;

  late final _is.ColumnInt plays;

  late final _is.ColumnInt skips;

  @override
  List<_is.Column> get columns => [
    id,
    text,
    card,
    state,
    approvals,
    plays,
    skips,
  ];
}

class TopicRowInclude extends _is.IncludeObject {
  TopicRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TopicRow.t;
}

class TopicRowIncludeList extends _is.IncludeList {
  TopicRowIncludeList._({
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TopicRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TopicRow.t;
}

class TopicRowRepository {
  const TopicRowRepository._();

  /// Returns a list of [TopicRow]s matching the given query parameters.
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
  Future<List<TopicRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TopicRow>(
      where: where?.call(TopicRow.t),
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TopicRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TopicRow.t`.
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
  _ida.Stream<List<TopicRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TopicRow>(
      where: where?.call(TopicRow.t),
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TopicRow] matching the given query parameters.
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
  Future<TopicRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    int? offset,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TopicRow>(
      where: where?.call(TopicRow.t),
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TopicRow] by its [id] or null if no such row exists.
  Future<TopicRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TopicRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TopicRow]s in the list and returns the inserted rows.
  ///
  /// The returned [TopicRow]s will have their `id` fields set.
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
  Future<List<TopicRow>> insert(
    _is.DatabaseSession session,
    List<TopicRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TopicRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TopicRow] and returns the inserted row.
  ///
  /// The returned [TopicRow] will have its `id` field set.
  Future<TopicRow> insertRow(
    _is.DatabaseSession session,
    TopicRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TopicRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TopicRow]s in the list and returns the resulting rows.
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
  /// The returned [TopicRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TopicRow>> upsert(
    _is.DatabaseSession session,
    List<TopicRow> rows, {
    required _is.ColumnSelections<TopicRowTable> conflictColumns,
    _is.ColumnSelections<TopicRowTable>? updateColumns,
    _is.WhereExpressionBuilder<TopicRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TopicRow>(
      rows,
      conflictColumns: conflictColumns(TopicRow.t),
      updateColumns: updateColumns?.call(TopicRow.t),
      updateWhere: updateWhere?.call(TopicRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TopicRow] and returns the resulting row.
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
  /// The returned [TopicRow] will have its `id` field set.
  Future<TopicRow?> upsertRow(
    _is.DatabaseSession session,
    TopicRow row, {
    required _is.ColumnSelections<TopicRowTable> conflictColumns,
    _is.ColumnSelections<TopicRowTable>? updateColumns,
    _is.WhereExpressionBuilder<TopicRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TopicRow>(
      row,
      conflictColumns: conflictColumns(TopicRow.t),
      updateColumns: updateColumns?.call(TopicRow.t),
      updateWhere: updateWhere?.call(TopicRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [TopicRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TopicRow>> update(
    _is.DatabaseSession session,
    List<TopicRow> rows, {
    _is.ColumnSelections<TopicRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TopicRow>(
      rows,
      columns: columns?.call(TopicRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TopicRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TopicRow> updateRow(
    _is.DatabaseSession session,
    TopicRow row, {
    _is.ColumnSelections<TopicRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TopicRow>(
      row,
      columns: columns?.call(TopicRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TopicRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TopicRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TopicRowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TopicRow>(
      id,
      columnValues: columnValues(TopicRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TopicRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TopicRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TopicRowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TopicRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TopicRow>(
      columnValues: columnValues(TopicRow.t.updateTable),
      where: where(TopicRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TopicRow]s in the list and returns the deleted rows.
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
  Future<List<TopicRow>> delete(
    _is.DatabaseSession session,
    List<TopicRow> rows, {
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TopicRow>(
      rows,
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TopicRow].
  Future<TopicRow> deleteRow(
    _is.DatabaseSession session,
    TopicRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TopicRow>(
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
  Future<List<TopicRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TopicRowTable> where,
    _is.OrderByBuilder<TopicRowTable>? orderBy,
    _is.OrderByListBuilder<TopicRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TopicRow>(
      where: where(TopicRow.t),
      orderBy: orderBy?.call(TopicRow.t),
      orderByList: orderByList?.call(TopicRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TopicRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TopicRow>(
      where: where?.call(TopicRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TopicRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TopicRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TopicRow>(
      where: where(TopicRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
