/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:lighthouse_ai_server/src/generated/protocol.dart' as _i9tcty0h;
import 'package:serverpod/serverpod.dart' as _is;
import '../commonlight/contribution.dart' as _ifvnvake;

abstract class RoomMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoomMember._({
    this.id,
    required this.sessionRoomId,
    this.authUserId,
    required this.displayName,
    String? colorHex,
    DateTime? joinedAt,
    this.contributions,
  }) : colorHex = colorHex ?? '#FFD166',
       joinedAt = joinedAt ?? DateTime.now();

  factory RoomMember({
    int? id,
    required int sessionRoomId,
    _is.UuidValue? authUserId,
    required String displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] as int?,
      sessionRoomId: jsonSerialization['sessionRoomId'] as int,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      displayName: jsonSerialization['displayName'] as String,
      colorHex: jsonSerialization['colorHex'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      contributions: jsonSerialization['contributions'] == null
          ? null
          : _i9tcty0h.Protocol().deserialize<List<_ifvnvake.Contribution>>(
              jsonSerialization['contributions'],
            ),
    );
  }

  static final t = RoomMemberTable();

  static const db = RoomMemberRepository._();

  @override
  int? id;

  int sessionRoomId;

  _is.UuidValue? authUserId;

  String displayName;

  String colorHex;

  DateTime joinedAt;

  List<_ifvnvake.Contribution>? contributions;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomMember copyWith({
    int? id,
    int? sessionRoomId,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    String? displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions =
        const _is.$UndefinedList<_ifvnvake.Contribution>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id,
      'sessionRoomId': sessionRoomId,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'displayName': displayName,
      'colorHex': colorHex,
      'joinedAt': joinedAt.toJson(),
      if (contributions != null)
        'contributions': contributions?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id,
      'sessionRoomId': sessionRoomId,
      'displayName': displayName,
      'colorHex': colorHex,
      'joinedAt': joinedAt.toJson(),
      if (contributions != null)
        'contributions': contributions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  static RoomMemberInclude include({
    _ifvnvake.ContributionIncludeList? contributions,
  }) {
    return RoomMemberInclude._(contributions: contributions);
  }

  static RoomMemberIncludeList includeList({
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    RoomMemberInclude? include,
  }) {
    return RoomMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    int? id,
    required int sessionRoomId,
    _is.UuidValue? authUserId,
    required String displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions,
  }) : super._(
         id: id,
         sessionRoomId: sessionRoomId,
         authUserId: authUserId,
         displayName: displayName,
         colorHex: colorHex,
         joinedAt: joinedAt,
         contributions: contributions,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomMember copyWith({
    Object? id = _Undefined,
    int? sessionRoomId,
    _is.UuidValue? authUserId = const _is.$UndefinedUuidValue(),
    String? displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions =
        const _is.$UndefinedList<_ifvnvake.Contribution>(),
  }) {
    return RoomMember(
      id: id is int? ? id : this.id,
      sessionRoomId: sessionRoomId ?? this.sessionRoomId,
      authUserId: authUserId is _is.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      displayName: displayName ?? this.displayName,
      colorHex: colorHex ?? this.colorHex,
      joinedAt: joinedAt ?? this.joinedAt,
      contributions: contributions is _is.UndefinedSentinel
          ? this.contributions?.map((e0) => e0.copyWith()).toList()
          : contributions,
    );
  }
}

class RoomMemberUpdateTable extends _is.UpdateTable<RoomMemberTable> {
  RoomMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> sessionRoomId(int value) => _is.ColumnValue(
    table.sessionRoomId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class RoomMemberTable extends _is.Table<int?> {
  RoomMemberTable({super.tableRelation}) : super(tableName: 'room_member') {
    updateTable = RoomMemberUpdateTable(this);
    sessionRoomId = _is.ColumnInt(
      'sessionRoomId',
      this,
    );
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
      hasDefault: true,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final RoomMemberUpdateTable updateTable;

  late final _is.ColumnInt sessionRoomId;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString displayName;

  late final _is.ColumnString colorHex;

  late final _is.ColumnDateTime joinedAt;

  _ifvnvake.ContributionTable? ___contributions;

  _is.ManyRelation<_ifvnvake.ContributionTable>? _contributions;

  _ifvnvake.ContributionTable get __contributions {
    if (___contributions != null) return ___contributions!;
    ___contributions = _is.createRelationTable(
      relationFieldName: '__contributions',
      field: RoomMember.t.id,
      foreignField: _ifvnvake.Contribution.t.roomMemberId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ifvnvake.ContributionTable(tableRelation: foreignTableRelation),
    );
    return ___contributions!;
  }

  _is.ManyRelation<_ifvnvake.ContributionTable> get contributions {
    if (_contributions != null) return _contributions!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'contributions',
      field: RoomMember.t.id,
      foreignField: _ifvnvake.Contribution.t.roomMemberId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ifvnvake.ContributionTable(tableRelation: foreignTableRelation),
    );
    _contributions = _is.ManyRelation<_ifvnvake.ContributionTable>(
      tableWithRelations: relationTable,
      table: _ifvnvake.ContributionTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _contributions!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    sessionRoomId,
    authUserId,
    displayName,
    colorHex,
    joinedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'contributions') {
      return __contributions;
    }
    return null;
  }
}

class RoomMemberInclude extends _is.IncludeObject {
  RoomMemberInclude._({_ifvnvake.ContributionIncludeList? contributions}) {
    _contributions = contributions;
  }

  _ifvnvake.ContributionIncludeList? _contributions;

  @override
  Map<String, _is.Include?> get includes => {'contributions': _contributions};

  @override
  _is.Table<int?> get table => RoomMember.t;
}

class RoomMemberIncludeList extends _is.IncludeList {
  RoomMemberIncludeList._({
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoomMember.t;
}

class RoomMemberRepository {
  const RoomMemberRepository._();

  final attach = const RoomMemberAttachRepository._();

  final attachRow = const RoomMemberAttachRowRepository._();

  /// Returns a list of [RoomMember]s matching the given query parameters.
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
  Future<List<RoomMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    _is.Transaction? transaction,
    RoomMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomMember>(
      where: where?.call(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoomMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoomMember.t`.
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
  _ida.Stream<List<RoomMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    RoomMemberInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoomMember>(
      where: where?.call(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoomMember] matching the given query parameters.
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
  Future<RoomMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    _is.Transaction? transaction,
    RoomMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomMember>(
      where: where?.call(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomMember] by its [id] or null if no such row exists.
  Future<RoomMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    RoomMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomMember>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomMember]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomMember]s will have their `id` fields set.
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
  Future<List<RoomMember>> insert(
    _is.DatabaseSession session,
    List<RoomMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoomMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoomMember] and returns the inserted row.
  ///
  /// The returned [RoomMember] will have its `id` field set.
  Future<RoomMember> insertRow(
    _is.DatabaseSession session,
    RoomMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoomMember]s in the list and returns the resulting rows.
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
  /// The returned [RoomMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomMember>> upsert(
    _is.DatabaseSession session,
    List<RoomMember> rows, {
    required _is.ColumnSelections<RoomMemberTable> conflictColumns,
    _is.ColumnSelections<RoomMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoomMember>(
      rows,
      conflictColumns: conflictColumns(RoomMember.t),
      updateColumns: updateColumns?.call(RoomMember.t),
      updateWhere: updateWhere?.call(RoomMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoomMember] and returns the resulting row.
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
  /// The returned [RoomMember] will have its `id` field set.
  Future<RoomMember?> upsertRow(
    _is.DatabaseSession session,
    RoomMember row, {
    required _is.ColumnSelections<RoomMemberTable> conflictColumns,
    _is.ColumnSelections<RoomMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoomMember>(
      row,
      conflictColumns: conflictColumns(RoomMember.t),
      updateColumns: updateColumns?.call(RoomMember.t),
      updateWhere: updateWhere?.call(RoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoomMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomMember>> update(
    _is.DatabaseSession session,
    List<RoomMember> rows, {
    _is.ColumnSelections<RoomMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoomMember>(
      rows,
      columns: columns?.call(RoomMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoomMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomMember> updateRow(
    _is.DatabaseSession session,
    RoomMember row, {
    _is.ColumnSelections<RoomMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomMember>(
      row,
      columns: columns?.call(RoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoomMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomMember>(
      id,
      columnValues: columnValues(RoomMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoomMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoomMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoomMember>(
      columnValues: columnValues(RoomMember.t.updateTable),
      where: where(RoomMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoomMember]s in the list and returns the deleted rows.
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
  Future<List<RoomMember>> delete(
    _is.DatabaseSession session,
    List<RoomMember> rows, {
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoomMember>(
      rows,
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoomMember].
  Future<RoomMember> deleteRow(
    _is.DatabaseSession session,
    RoomMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomMember>(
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
  Future<List<RoomMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomMemberTable> where,
    _is.OrderByBuilder<RoomMemberTable>? orderBy,
    _is.OrderByListBuilder<RoomMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoomMember>(
      where: where(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoomMember>(
      where: where?.call(RoomMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomMember>(
      where: where(RoomMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RoomMemberAttachRepository {
  const RoomMemberAttachRepository._();

  /// Creates a relation between this [RoomMember] and the given [Contribution]s
  /// by setting each [Contribution]'s foreign key `roomMemberId` to refer to this [RoomMember].
  Future<void> contributions(
    _is.DatabaseSession session,
    RoomMember roomMember,
    List<_ifvnvake.Contribution> contribution, {
    _is.Transaction? transaction,
  }) async {
    if (contribution.any((e) => e.id == null)) {
      throw ArgumentError.notNull('contribution.id');
    }
    if (roomMember.id == null) {
      throw ArgumentError.notNull('roomMember.id');
    }

    var $contribution = contribution
        .map((e) => e.copyWith(roomMemberId: roomMember.id))
        .toList();
    await session.db.update<_ifvnvake.Contribution>(
      $contribution,
      columns: [_ifvnvake.Contribution.t.roomMemberId],
      transaction: transaction,
    );
  }
}

class RoomMemberAttachRowRepository {
  const RoomMemberAttachRowRepository._();

  /// Creates a relation between this [RoomMember] and the given [Contribution]
  /// by setting the [Contribution]'s foreign key `roomMemberId` to refer to this [RoomMember].
  Future<void> contributions(
    _is.DatabaseSession session,
    RoomMember roomMember,
    _ifvnvake.Contribution contribution, {
    _is.Transaction? transaction,
  }) async {
    if (contribution.id == null) {
      throw ArgumentError.notNull('contribution.id');
    }
    if (roomMember.id == null) {
      throw ArgumentError.notNull('roomMember.id');
    }

    var $contribution = contribution.copyWith(roomMemberId: roomMember.id);
    await session.db.updateRow<_ifvnvake.Contribution>(
      $contribution,
      columns: [_ifvnvake.Contribution.t.roomMemberId],
      transaction: transaction,
    );
  }
}
