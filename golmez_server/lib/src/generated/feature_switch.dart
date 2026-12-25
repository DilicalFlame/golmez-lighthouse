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

abstract class FeatureSwitch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FeatureSwitch._({
    this.id,
    required this.key,
    required this.value,
  });

  factory FeatureSwitch({
    int? id,
    required String key,
    required String value,
  }) = _FeatureSwitchImpl;

  factory FeatureSwitch.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeatureSwitch(
      id: jsonSerialization['id'] as int?,
      key: jsonSerialization['key'] as String,
      value: jsonSerialization['value'] as String,
    );
  }

  static final t = FeatureSwitchTable();

  static const db = FeatureSwitchRepository._();

  @override
  int? id;

  String key;

  String value;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FeatureSwitch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FeatureSwitch copyWith({
    int? id,
    String? key,
    String? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeatureSwitch',
      if (id != null) 'id': id,
      'key': key,
      'value': value,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static FeatureSwitchInclude include() {
    return FeatureSwitchInclude._();
  }

  static FeatureSwitchIncludeList includeList({
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    FeatureSwitchInclude? include,
  }) {
    return FeatureSwitchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FeatureSwitchImpl extends FeatureSwitch {
  _FeatureSwitchImpl({
    int? id,
    required String key,
    required String value,
  }) : super._(
         id: id,
         key: key,
         value: value,
       );

  /// Returns a shallow copy of this [FeatureSwitch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FeatureSwitch copyWith({
    Object? id = _Undefined,
    String? key,
    String? value,
  }) {
    return FeatureSwitch(
      id: id is int? ? id : this.id,
      key: key ?? this.key,
      value: value ?? this.value,
    );
  }
}

class FeatureSwitchUpdateTable extends _is.UpdateTable<FeatureSwitchTable> {
  FeatureSwitchUpdateTable(super.table);

  _is.ColumnValue<String, String> key(String value) => _is.ColumnValue(
    table.key,
    value,
  );

  _is.ColumnValue<String, String> value(String value) => _is.ColumnValue(
    table.value,
    value,
  );
}

class FeatureSwitchTable extends _is.Table<int?> {
  FeatureSwitchTable({super.tableRelation})
    : super(tableName: 'feature_switch') {
    updateTable = FeatureSwitchUpdateTable(this);
    key = _is.ColumnString(
      'key',
      this,
    );
    value = _is.ColumnString(
      'value',
      this,
    );
  }

  late final FeatureSwitchUpdateTable updateTable;

  late final _is.ColumnString key;

  late final _is.ColumnString value;

  @override
  List<_is.Column> get columns => [
    id,
    key,
    value,
  ];
}

class FeatureSwitchInclude extends _is.IncludeObject {
  FeatureSwitchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FeatureSwitch.t;
}

class FeatureSwitchIncludeList extends _is.IncludeList {
  FeatureSwitchIncludeList._({
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FeatureSwitch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FeatureSwitch.t;
}

class FeatureSwitchRepository {
  const FeatureSwitchRepository._();

  /// Returns a list of [FeatureSwitch]s matching the given query parameters.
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
  Future<List<FeatureSwitch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FeatureSwitch>(
      where: where?.call(FeatureSwitch.t),
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FeatureSwitch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FeatureSwitch.t`.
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
  _ida.Stream<List<FeatureSwitch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FeatureSwitch>(
      where: where?.call(FeatureSwitch.t),
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FeatureSwitch] matching the given query parameters.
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
  Future<FeatureSwitch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    int? offset,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FeatureSwitch>(
      where: where?.call(FeatureSwitch.t),
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FeatureSwitch] by its [id] or null if no such row exists.
  Future<FeatureSwitch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FeatureSwitch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FeatureSwitch]s in the list and returns the inserted rows.
  ///
  /// The returned [FeatureSwitch]s will have their `id` fields set.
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
  Future<List<FeatureSwitch>> insert(
    _is.DatabaseSession session,
    List<FeatureSwitch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FeatureSwitch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FeatureSwitch] and returns the inserted row.
  ///
  /// The returned [FeatureSwitch] will have its `id` field set.
  Future<FeatureSwitch> insertRow(
    _is.DatabaseSession session,
    FeatureSwitch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FeatureSwitch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FeatureSwitch]s in the list and returns the resulting rows.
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
  /// The returned [FeatureSwitch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeatureSwitch>> upsert(
    _is.DatabaseSession session,
    List<FeatureSwitch> rows, {
    required _is.ColumnSelections<FeatureSwitchTable> conflictColumns,
    _is.ColumnSelections<FeatureSwitchTable>? updateColumns,
    _is.WhereExpressionBuilder<FeatureSwitchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FeatureSwitch>(
      rows,
      conflictColumns: conflictColumns(FeatureSwitch.t),
      updateColumns: updateColumns?.call(FeatureSwitch.t),
      updateWhere: updateWhere?.call(FeatureSwitch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FeatureSwitch] and returns the resulting row.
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
  /// The returned [FeatureSwitch] will have its `id` field set.
  Future<FeatureSwitch?> upsertRow(
    _is.DatabaseSession session,
    FeatureSwitch row, {
    required _is.ColumnSelections<FeatureSwitchTable> conflictColumns,
    _is.ColumnSelections<FeatureSwitchTable>? updateColumns,
    _is.WhereExpressionBuilder<FeatureSwitchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FeatureSwitch>(
      row,
      conflictColumns: conflictColumns(FeatureSwitch.t),
      updateColumns: updateColumns?.call(FeatureSwitch.t),
      updateWhere: updateWhere?.call(FeatureSwitch.t),
      transaction: transaction,
    );
  }

  /// Updates all [FeatureSwitch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeatureSwitch>> update(
    _is.DatabaseSession session,
    List<FeatureSwitch> rows, {
    _is.ColumnSelections<FeatureSwitchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FeatureSwitch>(
      rows,
      columns: columns?.call(FeatureSwitch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FeatureSwitch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FeatureSwitch> updateRow(
    _is.DatabaseSession session,
    FeatureSwitch row, {
    _is.ColumnSelections<FeatureSwitchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FeatureSwitch>(
      row,
      columns: columns?.call(FeatureSwitch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FeatureSwitch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FeatureSwitch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FeatureSwitchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FeatureSwitch>(
      id,
      columnValues: columnValues(FeatureSwitch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FeatureSwitch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FeatureSwitch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FeatureSwitchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FeatureSwitchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FeatureSwitch>(
      columnValues: columnValues(FeatureSwitch.t.updateTable),
      where: where(FeatureSwitch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FeatureSwitch]s in the list and returns the deleted rows.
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
  Future<List<FeatureSwitch>> delete(
    _is.DatabaseSession session,
    List<FeatureSwitch> rows, {
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FeatureSwitch>(
      rows,
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FeatureSwitch].
  Future<FeatureSwitch> deleteRow(
    _is.DatabaseSession session,
    FeatureSwitch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FeatureSwitch>(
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
  Future<List<FeatureSwitch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FeatureSwitchTable> where,
    _is.OrderByBuilder<FeatureSwitchTable>? orderBy,
    _is.OrderByListBuilder<FeatureSwitchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FeatureSwitch>(
      where: where(FeatureSwitch.t),
      orderBy: orderBy?.call(FeatureSwitch.t),
      orderByList: orderByList?.call(FeatureSwitch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FeatureSwitchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FeatureSwitch>(
      where: where?.call(FeatureSwitch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FeatureSwitch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FeatureSwitchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FeatureSwitch>(
      where: where(FeatureSwitch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
