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
import 'package:serverpod/serverpod.dart' as _is;

abstract class Problem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Problem._({
    this.id,
    required this.title,
    required this.by,
    required this.prize,
    required this.closesAt,
    this.winnerId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Problem({
    int? id,
    required String title,
    required String by,
    required String prize,
    required DateTime closesAt,
    int? winnerId,
    DateTime? createdAt,
  }) = _ProblemImpl;

  factory Problem.fromJson(Map<String, dynamic> jsonSerialization) {
    return Problem(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      by: jsonSerialization['by'] as String,
      prize: jsonSerialization['prize'] as String,
      closesAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['closesAt'],
      ),
      winnerId: jsonSerialization['winnerId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ProblemTable();

  static const db = ProblemRepository._();

  @override
  int? id;

  /// A real problem somebody outside has asked for help with.
  String title;

  String by;

  String prize;

  DateTime closesAt;

  int? winnerId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Problem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Problem copyWith({
    int? id,
    String? title,
    String? by,
    String? prize,
    DateTime? closesAt,
    int? winnerId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Problem',
      if (id != null) 'id': id,
      'title': title,
      'by': by,
      'prize': prize,
      'closesAt': closesAt.toJson(),
      if (winnerId != null) 'winnerId': winnerId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ProblemInclude include() {
    return ProblemInclude._();
  }

  static ProblemIncludeList includeList({
    _is.WhereExpressionBuilder<ProblemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    ProblemInclude? include,
  }) {
    return ProblemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProblemImpl extends Problem {
  _ProblemImpl({
    int? id,
    required String title,
    required String by,
    required String prize,
    required DateTime closesAt,
    int? winnerId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         by: by,
         prize: prize,
         closesAt: closesAt,
         winnerId: winnerId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Problem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Problem copyWith({
    Object? id = _Undefined,
    String? title,
    String? by,
    String? prize,
    DateTime? closesAt,
    Object? winnerId = _Undefined,
    DateTime? createdAt,
  }) {
    return Problem(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      by: by ?? this.by,
      prize: prize ?? this.prize,
      closesAt: closesAt ?? this.closesAt,
      winnerId: winnerId is int? ? winnerId : this.winnerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProblemUpdateTable extends _is.UpdateTable<ProblemTable> {
  ProblemUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> by(String value) => _is.ColumnValue(
    table.by,
    value,
  );

  _is.ColumnValue<String, String> prize(String value) => _is.ColumnValue(
    table.prize,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> closesAt(DateTime value) =>
      _is.ColumnValue(
        table.closesAt,
        value,
      );

  _is.ColumnValue<int, int> winnerId(int? value) => _is.ColumnValue(
    table.winnerId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProblemTable extends _is.Table<int?> {
  ProblemTable({super.tableRelation}) : super(tableName: 'problem') {
    updateTable = ProblemUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    by = _is.ColumnString(
      'by',
      this,
    );
    prize = _is.ColumnString(
      'prize',
      this,
    );
    closesAt = _is.ColumnDateTime(
      'closesAt',
      this,
    );
    winnerId = _is.ColumnInt(
      'winnerId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ProblemUpdateTable updateTable;

  /// A real problem somebody outside has asked for help with.
  late final _is.ColumnString title;

  late final _is.ColumnString by;

  late final _is.ColumnString prize;

  late final _is.ColumnDateTime closesAt;

  late final _is.ColumnInt winnerId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    by,
    prize,
    closesAt,
    winnerId,
    createdAt,
  ];
}

class ProblemInclude extends _is.IncludeObject {
  ProblemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Problem.t;
}

class ProblemIncludeList extends _is.IncludeList {
  ProblemIncludeList._({
    _is.WhereExpressionBuilder<ProblemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Problem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Problem.t;
}

class ProblemRepository {
  const ProblemRepository._();

  /// Returns a list of [Problem]s matching the given query parameters.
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
  Future<List<Problem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Problem>(
      where: where?.call(Problem.t),
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Problem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Problem.t`.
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
  _ida.Stream<List<Problem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Problem>(
      where: where?.call(Problem.t),
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Problem] matching the given query parameters.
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
  Future<Problem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemTable>? where,
    int? offset,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Problem>(
      where: where?.call(Problem.t),
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Problem] by its [id] or null if no such row exists.
  Future<Problem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Problem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Problem]s in the list and returns the inserted rows.
  ///
  /// The returned [Problem]s will have their `id` fields set.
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
  Future<List<Problem>> insert(
    _is.DatabaseSession session,
    List<Problem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Problem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Problem] and returns the inserted row.
  ///
  /// The returned [Problem] will have its `id` field set.
  Future<Problem> insertRow(
    _is.DatabaseSession session,
    Problem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Problem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Problem]s in the list and returns the resulting rows.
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
  /// The returned [Problem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Problem>> upsert(
    _is.DatabaseSession session,
    List<Problem> rows, {
    required _is.ColumnSelections<ProblemTable> conflictColumns,
    _is.ColumnSelections<ProblemTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Problem>(
      rows,
      conflictColumns: conflictColumns(Problem.t),
      updateColumns: updateColumns?.call(Problem.t),
      updateWhere: updateWhere?.call(Problem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Problem] and returns the resulting row.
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
  /// The returned [Problem] will have its `id` field set.
  Future<Problem?> upsertRow(
    _is.DatabaseSession session,
    Problem row, {
    required _is.ColumnSelections<ProblemTable> conflictColumns,
    _is.ColumnSelections<ProblemTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Problem>(
      row,
      conflictColumns: conflictColumns(Problem.t),
      updateColumns: updateColumns?.call(Problem.t),
      updateWhere: updateWhere?.call(Problem.t),
      transaction: transaction,
    );
  }

  /// Updates all [Problem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Problem>> update(
    _is.DatabaseSession session,
    List<Problem> rows, {
    _is.ColumnSelections<ProblemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Problem>(
      rows,
      columns: columns?.call(Problem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Problem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Problem> updateRow(
    _is.DatabaseSession session,
    Problem row, {
    _is.ColumnSelections<ProblemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Problem>(
      row,
      columns: columns?.call(Problem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Problem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Problem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProblemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Problem>(
      id,
      columnValues: columnValues(Problem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Problem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Problem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProblemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProblemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Problem>(
      columnValues: columnValues(Problem.t.updateTable),
      where: where(Problem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Problem]s in the list and returns the deleted rows.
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
  Future<List<Problem>> delete(
    _is.DatabaseSession session,
    List<Problem> rows, {
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Problem>(
      rows,
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Problem].
  Future<Problem> deleteRow(
    _is.DatabaseSession session,
    Problem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Problem>(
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
  Future<List<Problem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemTable> where,
    _is.OrderByBuilder<ProblemTable>? orderBy,
    _is.OrderByListBuilder<ProblemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Problem>(
      where: where(Problem.t),
      orderBy: orderBy?.call(Problem.t),
      orderByList: orderByList?.call(Problem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Problem>(
      where: where?.call(Problem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Problem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Problem>(
      where: where(Problem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
