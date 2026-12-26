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

abstract class LighthouseParticipant
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LighthouseParticipant._({
    this.id,
    required this.roomId,
    required this.nickname,
    this.participantSecret,
    bool? isHost,
    this.pendingTapAt,
    DateTime? joinedAt,
  }) : isHost = isHost ?? false,
       joinedAt = joinedAt ?? DateTime.now();

  factory LighthouseParticipant({
    int? id,
    required int roomId,
    required String nickname,
    String? participantSecret,
    bool? isHost,
    DateTime? pendingTapAt,
    DateTime? joinedAt,
  }) = _LighthouseParticipantImpl;

  factory LighthouseParticipant.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LighthouseParticipant(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      participantSecret: jsonSerialization['participantSecret'] as String?,
      isHost: jsonSerialization['isHost'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      pendingTapAt: jsonSerialization['pendingTapAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['pendingTapAt'],
            ),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  static final t = LighthouseParticipantTable();

  static const db = LighthouseParticipantRepository._();

  @override
  int? id;

  int roomId;

  String nickname;

  String? participantSecret;

  bool isHost;

  DateTime? pendingTapAt;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LighthouseParticipant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LighthouseParticipant copyWith({
    int? id,
    int? roomId,
    String? nickname,
    String? participantSecret,
    bool? isHost,
    DateTime? pendingTapAt = const _is.$UndefinedDateTime(),
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LighthouseParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      if (participantSecret != null) 'participantSecret': participantSecret,
      'isHost': isHost,
      if (pendingTapAt != null) 'pendingTapAt': pendingTapAt?.toJson(),
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LighthouseParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static LighthouseParticipantInclude include() {
    return LighthouseParticipantInclude._();
  }

  static LighthouseParticipantIncludeList includeList({
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    LighthouseParticipantInclude? include,
  }) {
    return LighthouseParticipantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LighthouseParticipantImpl extends LighthouseParticipant {
  _LighthouseParticipantImpl({
    int? id,
    required int roomId,
    required String nickname,
    String? participantSecret,
    bool? isHost,
    DateTime? pendingTapAt,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         nickname: nickname,
         participantSecret: participantSecret,
         isHost: isHost,
         pendingTapAt: pendingTapAt,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [LighthouseParticipant]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LighthouseParticipant copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? nickname,
    Object? participantSecret = _Undefined,
    bool? isHost,
    DateTime? pendingTapAt = const _is.$UndefinedDateTime(),
    DateTime? joinedAt,
  }) {
    return LighthouseParticipant(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      nickname: nickname ?? this.nickname,
      participantSecret: participantSecret is String?
          ? participantSecret
          : this.participantSecret,
      isHost: isHost ?? this.isHost,
      pendingTapAt: pendingTapAt is _is.UndefinedSentinel
          ? this.pendingTapAt
          : pendingTapAt,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class LighthouseParticipantUpdateTable
    extends _is.UpdateTable<LighthouseParticipantTable> {
  LighthouseParticipantUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> nickname(String value) => _is.ColumnValue(
    table.nickname,
    value,
  );

  _is.ColumnValue<String, String> participantSecret(String? value) =>
      _is.ColumnValue(
        table.participantSecret,
        value,
      );

  _is.ColumnValue<bool, bool> isHost(bool value) => _is.ColumnValue(
    table.isHost,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> pendingTapAt(DateTime? value) =>
      _is.ColumnValue(
        table.pendingTapAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class LighthouseParticipantTable extends _is.Table<int?> {
  LighthouseParticipantTable({super.tableRelation})
    : super(tableName: 'lighthouse_participant') {
    updateTable = LighthouseParticipantUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    nickname = _is.ColumnString(
      'nickname',
      this,
    );
    participantSecret = _is.ColumnString(
      'participantSecret',
      this,
    );
    isHost = _is.ColumnBool(
      'isHost',
      this,
      hasDefault: true,
    );
    pendingTapAt = _is.ColumnDateTime(
      'pendingTapAt',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final LighthouseParticipantUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString nickname;

  late final _is.ColumnString participantSecret;

  late final _is.ColumnBool isHost;

  late final _is.ColumnDateTime pendingTapAt;

  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    nickname,
    participantSecret,
    isHost,
    pendingTapAt,
    joinedAt,
  ];
}

class LighthouseParticipantInclude extends _is.IncludeObject {
  LighthouseParticipantInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LighthouseParticipant.t;
}

class LighthouseParticipantIncludeList extends _is.IncludeList {
  LighthouseParticipantIncludeList._({
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LighthouseParticipant.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LighthouseParticipant.t;
}

class LighthouseParticipantRepository {
  const LighthouseParticipantRepository._();

  /// Returns a list of [LighthouseParticipant]s matching the given query parameters.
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
  Future<List<LighthouseParticipant>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LighthouseParticipant>(
      where: where?.call(LighthouseParticipant.t),
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LighthouseParticipant]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LighthouseParticipant.t`.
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
  _ida.Stream<List<LighthouseParticipant>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LighthouseParticipant>(
      where: where?.call(LighthouseParticipant.t),
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LighthouseParticipant] matching the given query parameters.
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
  Future<LighthouseParticipant?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    int? offset,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LighthouseParticipant>(
      where: where?.call(LighthouseParticipant.t),
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LighthouseParticipant] by its [id] or null if no such row exists.
  Future<LighthouseParticipant?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LighthouseParticipant>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LighthouseParticipant]s in the list and returns the inserted rows.
  ///
  /// The returned [LighthouseParticipant]s will have their `id` fields set.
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
  Future<List<LighthouseParticipant>> insert(
    _is.DatabaseSession session,
    List<LighthouseParticipant> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LighthouseParticipant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LighthouseParticipant] and returns the inserted row.
  ///
  /// The returned [LighthouseParticipant] will have its `id` field set.
  Future<LighthouseParticipant> insertRow(
    _is.DatabaseSession session,
    LighthouseParticipant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LighthouseParticipant>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LighthouseParticipant]s in the list and returns the resulting rows.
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
  /// The returned [LighthouseParticipant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseParticipant>> upsert(
    _is.DatabaseSession session,
    List<LighthouseParticipant> rows, {
    required _is.ColumnSelections<LighthouseParticipantTable> conflictColumns,
    _is.ColumnSelections<LighthouseParticipantTable>? updateColumns,
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LighthouseParticipant>(
      rows,
      conflictColumns: conflictColumns(LighthouseParticipant.t),
      updateColumns: updateColumns?.call(LighthouseParticipant.t),
      updateWhere: updateWhere?.call(LighthouseParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LighthouseParticipant] and returns the resulting row.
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
  /// The returned [LighthouseParticipant] will have its `id` field set.
  Future<LighthouseParticipant?> upsertRow(
    _is.DatabaseSession session,
    LighthouseParticipant row, {
    required _is.ColumnSelections<LighthouseParticipantTable> conflictColumns,
    _is.ColumnSelections<LighthouseParticipantTable>? updateColumns,
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LighthouseParticipant>(
      row,
      conflictColumns: conflictColumns(LighthouseParticipant.t),
      updateColumns: updateColumns?.call(LighthouseParticipant.t),
      updateWhere: updateWhere?.call(LighthouseParticipant.t),
      transaction: transaction,
    );
  }

  /// Updates all [LighthouseParticipant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseParticipant>> update(
    _is.DatabaseSession session,
    List<LighthouseParticipant> rows, {
    _is.ColumnSelections<LighthouseParticipantTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LighthouseParticipant>(
      rows,
      columns: columns?.call(LighthouseParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LighthouseParticipant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LighthouseParticipant> updateRow(
    _is.DatabaseSession session,
    LighthouseParticipant row, {
    _is.ColumnSelections<LighthouseParticipantTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LighthouseParticipant>(
      row,
      columns: columns?.call(LighthouseParticipant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LighthouseParticipant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LighthouseParticipant?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LighthouseParticipantUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LighthouseParticipant>(
      id,
      columnValues: columnValues(LighthouseParticipant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LighthouseParticipant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseParticipant>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LighthouseParticipantUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LighthouseParticipantTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LighthouseParticipant>(
      columnValues: columnValues(LighthouseParticipant.t.updateTable),
      where: where(LighthouseParticipant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LighthouseParticipant]s in the list and returns the deleted rows.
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
  Future<List<LighthouseParticipant>> delete(
    _is.DatabaseSession session,
    List<LighthouseParticipant> rows, {
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LighthouseParticipant>(
      rows,
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LighthouseParticipant].
  Future<LighthouseParticipant> deleteRow(
    _is.DatabaseSession session,
    LighthouseParticipant row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LighthouseParticipant>(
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
  Future<List<LighthouseParticipant>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LighthouseParticipantTable> where,
    _is.OrderByBuilder<LighthouseParticipantTable>? orderBy,
    _is.OrderByListBuilder<LighthouseParticipantTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LighthouseParticipant>(
      where: where(LighthouseParticipant.t),
      orderBy: orderBy?.call(LighthouseParticipant.t),
      orderByList: orderByList?.call(LighthouseParticipant.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseParticipantTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LighthouseParticipant>(
      where: where?.call(LighthouseParticipant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LighthouseParticipant] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LighthouseParticipantTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LighthouseParticipant>(
      where: where(LighthouseParticipant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
