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

abstract class ProblemEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ProblemEntry._({
    this.id,
    required this.problemId,
    required this.planId,
    required this.agreed,
    bool? sent,
  }) : sent = sent ?? false;

  factory ProblemEntry({
    int? id,
    required int problemId,
    required int planId,
    required List<int> agreed,
    bool? sent,
  }) = _ProblemEntryImpl;

  factory ProblemEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProblemEntry(
      id: jsonSerialization['id'] as int?,
      problemId: jsonSerialization['problemId'] as int,
      planId: jsonSerialization['planId'] as int,
      agreed: _iz5htk8q.Protocol().deserialize<List<int>>(
        jsonSerialization['agreed'],
      ),
      sent: jsonSerialization['sent'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['sent']),
    );
  }

  static final t = ProblemEntryTable();

  static const db = ProblemEntryRepository._();

  @override
  int? id;

  int problemId;

  int planId;

  /// Authors who agreed. It is sent when all of them have.
  List<int> agreed;

  bool sent;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProblemEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProblemEntry copyWith({
    int? id,
    int? problemId,
    int? planId,
    List<int>? agreed,
    bool? sent,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProblemEntry',
      if (id != null) 'id': id,
      'problemId': problemId,
      'planId': planId,
      'agreed': agreed.toJson(),
      'sent': sent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ProblemEntryInclude include() {
    return ProblemEntryInclude._();
  }

  static ProblemEntryIncludeList includeList({
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    ProblemEntryInclude? include,
  }) {
    return ProblemEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProblemEntryImpl extends ProblemEntry {
  _ProblemEntryImpl({
    int? id,
    required int problemId,
    required int planId,
    required List<int> agreed,
    bool? sent,
  }) : super._(
         id: id,
         problemId: problemId,
         planId: planId,
         agreed: agreed,
         sent: sent,
       );

  /// Returns a shallow copy of this [ProblemEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProblemEntry copyWith({
    Object? id = _Undefined,
    int? problemId,
    int? planId,
    List<int>? agreed,
    bool? sent,
  }) {
    return ProblemEntry(
      id: id is int? ? id : this.id,
      problemId: problemId ?? this.problemId,
      planId: planId ?? this.planId,
      agreed: agreed ?? this.agreed.map((e0) => e0).toList(),
      sent: sent ?? this.sent,
    );
  }
}

class ProblemEntryUpdateTable extends _is.UpdateTable<ProblemEntryTable> {
  ProblemEntryUpdateTable(super.table);

  _is.ColumnValue<int, int> problemId(int value) => _is.ColumnValue(
    table.problemId,
    value,
  );

  _is.ColumnValue<int, int> planId(int value) => _is.ColumnValue(
    table.planId,
    value,
  );

  _is.ColumnValue<List<int>, List<int>> agreed(List<int> value) =>
      _is.ColumnValue(
        table.agreed,
        value,
      );

  _is.ColumnValue<bool, bool> sent(bool value) => _is.ColumnValue(
    table.sent,
    value,
  );
}

class ProblemEntryTable extends _is.Table<int?> {
  ProblemEntryTable({super.tableRelation}) : super(tableName: 'problem_entry') {
    updateTable = ProblemEntryUpdateTable(this);
    problemId = _is.ColumnInt(
      'problemId',
      this,
    );
    planId = _is.ColumnInt(
      'planId',
      this,
    );
    agreed = _is.ColumnSerializable<List<int>>(
      'agreed',
      this,
    );
    sent = _is.ColumnBool(
      'sent',
      this,
      hasDefault: true,
    );
  }

  late final ProblemEntryUpdateTable updateTable;

  late final _is.ColumnInt problemId;

  late final _is.ColumnInt planId;

  /// Authors who agreed. It is sent when all of them have.
  late final _is.ColumnSerializable<List<int>> agreed;

  late final _is.ColumnBool sent;

  @override
  List<_is.Column> get columns => [
    id,
    problemId,
    planId,
    agreed,
    sent,
  ];
}

class ProblemEntryInclude extends _is.IncludeObject {
  ProblemEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ProblemEntry.t;
}

class ProblemEntryIncludeList extends _is.IncludeList {
  ProblemEntryIncludeList._({
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProblemEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ProblemEntry.t;
}

class ProblemEntryRepository {
  const ProblemEntryRepository._();

  /// Returns a list of [ProblemEntry]s matching the given query parameters.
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
  Future<List<ProblemEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProblemEntry>(
      where: where?.call(ProblemEntry.t),
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ProblemEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ProblemEntry.t`.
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
  _ida.Stream<List<ProblemEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ProblemEntry>(
      where: where?.call(ProblemEntry.t),
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ProblemEntry] matching the given query parameters.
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
  Future<ProblemEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProblemEntry>(
      where: where?.call(ProblemEntry.t),
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProblemEntry] by its [id] or null if no such row exists.
  Future<ProblemEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProblemEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProblemEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [ProblemEntry]s will have their `id` fields set.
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
  Future<List<ProblemEntry>> insert(
    _is.DatabaseSession session,
    List<ProblemEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ProblemEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ProblemEntry] and returns the inserted row.
  ///
  /// The returned [ProblemEntry] will have its `id` field set.
  Future<ProblemEntry> insertRow(
    _is.DatabaseSession session,
    ProblemEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProblemEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ProblemEntry]s in the list and returns the resulting rows.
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
  /// The returned [ProblemEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemEntry>> upsert(
    _is.DatabaseSession session,
    List<ProblemEntry> rows, {
    required _is.ColumnSelections<ProblemEntryTable> conflictColumns,
    _is.ColumnSelections<ProblemEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ProblemEntry>(
      rows,
      conflictColumns: conflictColumns(ProblemEntry.t),
      updateColumns: updateColumns?.call(ProblemEntry.t),
      updateWhere: updateWhere?.call(ProblemEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ProblemEntry] and returns the resulting row.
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
  /// The returned [ProblemEntry] will have its `id` field set.
  Future<ProblemEntry?> upsertRow(
    _is.DatabaseSession session,
    ProblemEntry row, {
    required _is.ColumnSelections<ProblemEntryTable> conflictColumns,
    _is.ColumnSelections<ProblemEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<ProblemEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ProblemEntry>(
      row,
      conflictColumns: conflictColumns(ProblemEntry.t),
      updateColumns: updateColumns?.call(ProblemEntry.t),
      updateWhere: updateWhere?.call(ProblemEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [ProblemEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemEntry>> update(
    _is.DatabaseSession session,
    List<ProblemEntry> rows, {
    _is.ColumnSelections<ProblemEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ProblemEntry>(
      rows,
      columns: columns?.call(ProblemEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ProblemEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProblemEntry> updateRow(
    _is.DatabaseSession session,
    ProblemEntry row, {
    _is.ColumnSelections<ProblemEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProblemEntry>(
      row,
      columns: columns?.call(ProblemEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProblemEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProblemEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProblemEntryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ProblemEntry>(
      id,
      columnValues: columnValues(ProblemEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProblemEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ProblemEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProblemEntryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProblemEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ProblemEntry>(
      columnValues: columnValues(ProblemEntry.t.updateTable),
      where: where(ProblemEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ProblemEntry]s in the list and returns the deleted rows.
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
  Future<List<ProblemEntry>> delete(
    _is.DatabaseSession session,
    List<ProblemEntry> rows, {
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ProblemEntry>(
      rows,
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ProblemEntry].
  Future<ProblemEntry> deleteRow(
    _is.DatabaseSession session,
    ProblemEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProblemEntry>(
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
  Future<List<ProblemEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemEntryTable> where,
    _is.OrderByBuilder<ProblemEntryTable>? orderBy,
    _is.OrderByListBuilder<ProblemEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ProblemEntry>(
      where: where(ProblemEntry.t),
      orderBy: orderBy?.call(ProblemEntry.t),
      orderByList: orderByList?.call(ProblemEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProblemEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ProblemEntry>(
      where: where?.call(ProblemEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProblemEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProblemEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProblemEntry>(
      where: where(ProblemEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
