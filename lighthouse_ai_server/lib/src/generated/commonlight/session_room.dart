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
import '../commonlight/room_member.dart' as _i02gibil;

abstract class SessionRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SessionRoom._({
    this.id,
    this.hostAuthUserId,
    required this.code,
    required this.title,
    required this.prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    this.members,
    this.contributions,
  }) : targetContributionCount = targetContributionCount ?? 5,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory SessionRoom({
    int? id,
    _is.UuidValue? hostAuthUserId,
    required String code,
    required String title,
    required String prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members,
    List<_ifvnvake.Contribution>? contributions,
  }) = _SessionRoomImpl;

  factory SessionRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return SessionRoom(
      id: jsonSerialization['id'] as int?,
      hostAuthUserId: jsonSerialization['hostAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['hostAuthUserId'],
            ),
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      prompt: jsonSerialization['prompt'] as String,
      targetContributionCount:
          jsonSerialization['targetContributionCount'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      members: jsonSerialization['members'] == null
          ? null
          : _i9tcty0h.Protocol().deserialize<List<_i02gibil.RoomMember>>(
              jsonSerialization['members'],
            ),
      contributions: jsonSerialization['contributions'] == null
          ? null
          : _i9tcty0h.Protocol().deserialize<List<_ifvnvake.Contribution>>(
              jsonSerialization['contributions'],
            ),
    );
  }

  static final t = SessionRoomTable();

  static const db = SessionRoomRepository._();

  @override
  int? id;

  _is.UuidValue? hostAuthUserId;

  String code;

  String title;

  String prompt;

  int targetContributionCount;

  bool isActive;

  DateTime createdAt;

  List<_i02gibil.RoomMember>? members;

  List<_ifvnvake.Contribution>? contributions;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SessionRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SessionRoom copyWith({
    int? id,
    _is.UuidValue? hostAuthUserId = const _is.$UndefinedUuidValue(),
    String? code,
    String? title,
    String? prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members =
        const _is.$UndefinedList<_i02gibil.RoomMember>(),
    List<_ifvnvake.Contribution>? contributions =
        const _is.$UndefinedList<_ifvnvake.Contribution>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SessionRoom',
      if (id != null) 'id': id,
      if (hostAuthUserId != null) 'hostAuthUserId': hostAuthUserId?.toJson(),
      'code': code,
      'title': title,
      'prompt': prompt,
      'targetContributionCount': targetContributionCount,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJson()),
      if (contributions != null)
        'contributions': contributions?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SessionRoom',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'prompt': prompt,
      'targetContributionCount': targetContributionCount,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (contributions != null)
        'contributions': contributions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  static SessionRoomInclude include({
    _i02gibil.RoomMemberIncludeList? members,
    _ifvnvake.ContributionIncludeList? contributions,
  }) {
    return SessionRoomInclude._(
      members: members,
      contributions: contributions,
    );
  }

  static SessionRoomIncludeList includeList({
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    SessionRoomInclude? include,
  }) {
    return SessionRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SessionRoomImpl extends SessionRoom {
  _SessionRoomImpl({
    int? id,
    _is.UuidValue? hostAuthUserId,
    required String code,
    required String title,
    required String prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members,
    List<_ifvnvake.Contribution>? contributions,
  }) : super._(
         id: id,
         hostAuthUserId: hostAuthUserId,
         code: code,
         title: title,
         prompt: prompt,
         targetContributionCount: targetContributionCount,
         isActive: isActive,
         createdAt: createdAt,
         members: members,
         contributions: contributions,
       );

  /// Returns a shallow copy of this [SessionRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SessionRoom copyWith({
    Object? id = _Undefined,
    _is.UuidValue? hostAuthUserId = const _is.$UndefinedUuidValue(),
    String? code,
    String? title,
    String? prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members =
        const _is.$UndefinedList<_i02gibil.RoomMember>(),
    List<_ifvnvake.Contribution>? contributions =
        const _is.$UndefinedList<_ifvnvake.Contribution>(),
  }) {
    return SessionRoom(
      id: id is int? ? id : this.id,
      hostAuthUserId: hostAuthUserId is _is.UndefinedSentinel
          ? this.hostAuthUserId
          : hostAuthUserId,
      code: code ?? this.code,
      title: title ?? this.title,
      prompt: prompt ?? this.prompt,
      targetContributionCount:
          targetContributionCount ?? this.targetContributionCount,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      members: members is _is.UndefinedSentinel
          ? this.members?.map((e0) => e0.copyWith()).toList()
          : members,
      contributions: contributions is _is.UndefinedSentinel
          ? this.contributions?.map((e0) => e0.copyWith()).toList()
          : contributions,
    );
  }
}

class SessionRoomUpdateTable extends _is.UpdateTable<SessionRoomTable> {
  SessionRoomUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> hostAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.hostAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> prompt(String value) => _is.ColumnValue(
    table.prompt,
    value,
  );

  _is.ColumnValue<int, int> targetContributionCount(int value) =>
      _is.ColumnValue(
        table.targetContributionCount,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SessionRoomTable extends _is.Table<int?> {
  SessionRoomTable({super.tableRelation}) : super(tableName: 'session_room') {
    updateTable = SessionRoomUpdateTable(this);
    hostAuthUserId = _is.ColumnUuid(
      'hostAuthUserId',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    prompt = _is.ColumnString(
      'prompt',
      this,
    );
    targetContributionCount = _is.ColumnInt(
      'targetContributionCount',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final SessionRoomUpdateTable updateTable;

  late final _is.ColumnUuid hostAuthUserId;

  late final _is.ColumnString code;

  late final _is.ColumnString title;

  late final _is.ColumnString prompt;

  late final _is.ColumnInt targetContributionCount;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  _i02gibil.RoomMemberTable? ___members;

  _is.ManyRelation<_i02gibil.RoomMemberTable>? _members;

  _ifvnvake.ContributionTable? ___contributions;

  _is.ManyRelation<_ifvnvake.ContributionTable>? _contributions;

  _i02gibil.RoomMemberTable get __members {
    if (___members != null) return ___members!;
    ___members = _is.createRelationTable(
      relationFieldName: '__members',
      field: SessionRoom.t.id,
      foreignField: _i02gibil.RoomMember.t.sessionRoomId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i02gibil.RoomMemberTable(tableRelation: foreignTableRelation),
    );
    return ___members!;
  }

  _ifvnvake.ContributionTable get __contributions {
    if (___contributions != null) return ___contributions!;
    ___contributions = _is.createRelationTable(
      relationFieldName: '__contributions',
      field: SessionRoom.t.id,
      foreignField: _ifvnvake.Contribution.t.sessionRoomId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ifvnvake.ContributionTable(tableRelation: foreignTableRelation),
    );
    return ___contributions!;
  }

  _is.ManyRelation<_i02gibil.RoomMemberTable> get members {
    if (_members != null) return _members!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'members',
      field: SessionRoom.t.id,
      foreignField: _i02gibil.RoomMember.t.sessionRoomId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i02gibil.RoomMemberTable(tableRelation: foreignTableRelation),
    );
    _members = _is.ManyRelation<_i02gibil.RoomMemberTable>(
      tableWithRelations: relationTable,
      table: _i02gibil.RoomMemberTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _members!;
  }

  _is.ManyRelation<_ifvnvake.ContributionTable> get contributions {
    if (_contributions != null) return _contributions!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'contributions',
      field: SessionRoom.t.id,
      foreignField: _ifvnvake.Contribution.t.sessionRoomId,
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
    hostAuthUserId,
    code,
    title,
    prompt,
    targetContributionCount,
    isActive,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'members') {
      return __members;
    }
    if (relationField == 'contributions') {
      return __contributions;
    }
    return null;
  }
}

class SessionRoomInclude extends _is.IncludeObject {
  SessionRoomInclude._({
    _i02gibil.RoomMemberIncludeList? members,
    _ifvnvake.ContributionIncludeList? contributions,
  }) {
    _members = members;
    _contributions = contributions;
  }

  _i02gibil.RoomMemberIncludeList? _members;

  _ifvnvake.ContributionIncludeList? _contributions;

  @override
  Map<String, _is.Include?> get includes => {
    'members': _members,
    'contributions': _contributions,
  };

  @override
  _is.Table<int?> get table => SessionRoom.t;
}

class SessionRoomIncludeList extends _is.IncludeList {
  SessionRoomIncludeList._({
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SessionRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SessionRoom.t;
}

class SessionRoomRepository {
  const SessionRoomRepository._();

  final attach = const SessionRoomAttachRepository._();

  final attachRow = const SessionRoomAttachRowRepository._();

  /// Returns a list of [SessionRoom]s matching the given query parameters.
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
  Future<List<SessionRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    _is.Transaction? transaction,
    SessionRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SessionRoom>(
      where: where?.call(SessionRoom.t),
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SessionRoom]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SessionRoom.t`.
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
  _ida.Stream<List<SessionRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    SessionRoomInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SessionRoom>(
      where: where?.call(SessionRoom.t),
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SessionRoom] matching the given query parameters.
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
  Future<SessionRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    _is.Transaction? transaction,
    SessionRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SessionRoom>(
      where: where?.call(SessionRoom.t),
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SessionRoom] by its [id] or null if no such row exists.
  Future<SessionRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    SessionRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SessionRoom>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SessionRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [SessionRoom]s will have their `id` fields set.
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
  Future<List<SessionRoom>> insert(
    _is.DatabaseSession session,
    List<SessionRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SessionRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SessionRoom] and returns the inserted row.
  ///
  /// The returned [SessionRoom] will have its `id` field set.
  Future<SessionRoom> insertRow(
    _is.DatabaseSession session,
    SessionRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SessionRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SessionRoom]s in the list and returns the resulting rows.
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
  /// The returned [SessionRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SessionRoom>> upsert(
    _is.DatabaseSession session,
    List<SessionRoom> rows, {
    required _is.ColumnSelections<SessionRoomTable> conflictColumns,
    _is.ColumnSelections<SessionRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<SessionRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SessionRoom>(
      rows,
      conflictColumns: conflictColumns(SessionRoom.t),
      updateColumns: updateColumns?.call(SessionRoom.t),
      updateWhere: updateWhere?.call(SessionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SessionRoom] and returns the resulting row.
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
  /// The returned [SessionRoom] will have its `id` field set.
  Future<SessionRoom?> upsertRow(
    _is.DatabaseSession session,
    SessionRoom row, {
    required _is.ColumnSelections<SessionRoomTable> conflictColumns,
    _is.ColumnSelections<SessionRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<SessionRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SessionRoom>(
      row,
      conflictColumns: conflictColumns(SessionRoom.t),
      updateColumns: updateColumns?.call(SessionRoom.t),
      updateWhere: updateWhere?.call(SessionRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [SessionRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SessionRoom>> update(
    _is.DatabaseSession session,
    List<SessionRoom> rows, {
    _is.ColumnSelections<SessionRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SessionRoom>(
      rows,
      columns: columns?.call(SessionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SessionRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SessionRoom> updateRow(
    _is.DatabaseSession session,
    SessionRoom row, {
    _is.ColumnSelections<SessionRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SessionRoom>(
      row,
      columns: columns?.call(SessionRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SessionRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SessionRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SessionRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SessionRoom>(
      id,
      columnValues: columnValues(SessionRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SessionRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SessionRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SessionRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SessionRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SessionRoom>(
      columnValues: columnValues(SessionRoom.t.updateTable),
      where: where(SessionRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SessionRoom]s in the list and returns the deleted rows.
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
  Future<List<SessionRoom>> delete(
    _is.DatabaseSession session,
    List<SessionRoom> rows, {
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SessionRoom>(
      rows,
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SessionRoom].
  Future<SessionRoom> deleteRow(
    _is.DatabaseSession session,
    SessionRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SessionRoom>(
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
  Future<List<SessionRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SessionRoomTable> where,
    _is.OrderByBuilder<SessionRoomTable>? orderBy,
    _is.OrderByListBuilder<SessionRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SessionRoom>(
      where: where(SessionRoom.t),
      orderBy: orderBy?.call(SessionRoom.t),
      orderByList: orderByList?.call(SessionRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SessionRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SessionRoom>(
      where: where?.call(SessionRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SessionRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SessionRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SessionRoom>(
      where: where(SessionRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class SessionRoomAttachRepository {
  const SessionRoomAttachRepository._();

  /// Creates a relation between this [SessionRoom] and the given [RoomMember]s
  /// by setting each [RoomMember]'s foreign key `sessionRoomId` to refer to this [SessionRoom].
  Future<void> members(
    _is.DatabaseSession session,
    SessionRoom sessionRoom,
    List<_i02gibil.RoomMember> roomMember, {
    _is.Transaction? transaction,
  }) async {
    if (roomMember.any((e) => e.id == null)) {
      throw ArgumentError.notNull('roomMember.id');
    }
    if (sessionRoom.id == null) {
      throw ArgumentError.notNull('sessionRoom.id');
    }

    var $roomMember = roomMember
        .map((e) => e.copyWith(sessionRoomId: sessionRoom.id))
        .toList();
    await session.db.update<_i02gibil.RoomMember>(
      $roomMember,
      columns: [_i02gibil.RoomMember.t.sessionRoomId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [SessionRoom] and the given [Contribution]s
  /// by setting each [Contribution]'s foreign key `sessionRoomId` to refer to this [SessionRoom].
  Future<void> contributions(
    _is.DatabaseSession session,
    SessionRoom sessionRoom,
    List<_ifvnvake.Contribution> contribution, {
    _is.Transaction? transaction,
  }) async {
    if (contribution.any((e) => e.id == null)) {
      throw ArgumentError.notNull('contribution.id');
    }
    if (sessionRoom.id == null) {
      throw ArgumentError.notNull('sessionRoom.id');
    }

    var $contribution = contribution
        .map((e) => e.copyWith(sessionRoomId: sessionRoom.id))
        .toList();
    await session.db.update<_ifvnvake.Contribution>(
      $contribution,
      columns: [_ifvnvake.Contribution.t.sessionRoomId],
      transaction: transaction,
    );
  }
}

class SessionRoomAttachRowRepository {
  const SessionRoomAttachRowRepository._();

  /// Creates a relation between this [SessionRoom] and the given [RoomMember]
  /// by setting the [RoomMember]'s foreign key `sessionRoomId` to refer to this [SessionRoom].
  Future<void> members(
    _is.DatabaseSession session,
    SessionRoom sessionRoom,
    _i02gibil.RoomMember roomMember, {
    _is.Transaction? transaction,
  }) async {
    if (roomMember.id == null) {
      throw ArgumentError.notNull('roomMember.id');
    }
    if (sessionRoom.id == null) {
      throw ArgumentError.notNull('sessionRoom.id');
    }

    var $roomMember = roomMember.copyWith(sessionRoomId: sessionRoom.id);
    await session.db.updateRow<_i02gibil.RoomMember>(
      $roomMember,
      columns: [_i02gibil.RoomMember.t.sessionRoomId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [SessionRoom] and the given [Contribution]
  /// by setting the [Contribution]'s foreign key `sessionRoomId` to refer to this [SessionRoom].
  Future<void> contributions(
    _is.DatabaseSession session,
    SessionRoom sessionRoom,
    _ifvnvake.Contribution contribution, {
    _is.Transaction? transaction,
  }) async {
    if (contribution.id == null) {
      throw ArgumentError.notNull('contribution.id');
    }
    if (sessionRoom.id == null) {
      throw ArgumentError.notNull('sessionRoom.id');
    }

    var $contribution = contribution.copyWith(sessionRoomId: sessionRoom.id);
    await session.db.updateRow<_ifvnvake.Contribution>(
      $contribution,
      columns: [_ifvnvake.Contribution.t.sessionRoomId],
      transaction: transaction,
    );
  }
}
