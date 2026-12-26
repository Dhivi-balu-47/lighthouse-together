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
import '../commonlight/lighthouse_participant.dart' as _izwu928i;
import '../commonlight/lighthouse_room_state.dart' as _iqz0ydty;

abstract class LighthouseRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LighthouseRoom._({
    this.id,
    required this.code,
    this.hostSecret,
    this.hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    this.endedAt,
    this.participants,
  }) : state = state ?? _iqz0ydty.LighthouseRoomState.waiting,
       syncCount = syncCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory LighthouseRoom({
    int? id,
    required String code,
    String? hostSecret,
    int? hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt,
    List<_izwu928i.LighthouseParticipant>? participants,
  }) = _LighthouseRoomImpl;

  factory LighthouseRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return LighthouseRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      hostSecret: jsonSerialization['hostSecret'] as String?,
      hostParticipantId: jsonSerialization['hostParticipantId'] as int?,
      state: jsonSerialization['state'] == null
          ? null
          : _iqz0ydty.LighthouseRoomState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      syncCount: jsonSerialization['syncCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      participants: jsonSerialization['participants'] == null
          ? null
          : _i9tcty0h.Protocol()
                .deserialize<List<_izwu928i.LighthouseParticipant>>(
                  jsonSerialization['participants'],
                ),
    );
  }

  static final t = LighthouseRoomTable();

  static const db = LighthouseRoomRepository._();

  @override
  int? id;

  String code;

  String? hostSecret;

  int? hostParticipantId;

  _iqz0ydty.LighthouseRoomState state;

  int syncCount;

  DateTime createdAt;

  DateTime? endedAt;

  List<_izwu928i.LighthouseParticipant>? participants;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LighthouseRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LighthouseRoom copyWith({
    int? id,
    String? code,
    String? hostSecret,
    int? hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    List<_izwu928i.LighthouseParticipant>? participants =
        const _is.$UndefinedList<_izwu928i.LighthouseParticipant>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LighthouseRoom',
      if (id != null) 'id': id,
      'code': code,
      if (hostSecret != null) 'hostSecret': hostSecret,
      if (hostParticipantId != null) 'hostParticipantId': hostParticipantId,
      'state': state.toJson(),
      'syncCount': syncCount,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (participants != null)
        'participants': participants?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LighthouseRoom',
      if (id != null) 'id': id,
      'code': code,
      if (hostParticipantId != null) 'hostParticipantId': hostParticipantId,
      'state': state.toJson(),
      'syncCount': syncCount,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (participants != null)
        'participants': participants?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  static LighthouseRoomInclude include({
    _izwu928i.LighthouseParticipantIncludeList? participants,
  }) {
    return LighthouseRoomInclude._(participants: participants);
  }

  static LighthouseRoomIncludeList includeList({
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    LighthouseRoomInclude? include,
  }) {
    return LighthouseRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LighthouseRoomImpl extends LighthouseRoom {
  _LighthouseRoomImpl({
    int? id,
    required String code,
    String? hostSecret,
    int? hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt,
    List<_izwu928i.LighthouseParticipant>? participants,
  }) : super._(
         id: id,
         code: code,
         hostSecret: hostSecret,
         hostParticipantId: hostParticipantId,
         state: state,
         syncCount: syncCount,
         createdAt: createdAt,
         endedAt: endedAt,
         participants: participants,
       );

  /// Returns a shallow copy of this [LighthouseRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LighthouseRoom copyWith({
    Object? id = _Undefined,
    String? code,
    Object? hostSecret = _Undefined,
    Object? hostParticipantId = _Undefined,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    List<_izwu928i.LighthouseParticipant>? participants =
        const _is.$UndefinedList<_izwu928i.LighthouseParticipant>(),
  }) {
    return LighthouseRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostSecret: hostSecret is String? ? hostSecret : this.hostSecret,
      hostParticipantId: hostParticipantId is int?
          ? hostParticipantId
          : this.hostParticipantId,
      state: state ?? this.state,
      syncCount: syncCount ?? this.syncCount,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
      participants: participants is _is.UndefinedSentinel
          ? this.participants?.map((e0) => e0.copyWith()).toList()
          : participants,
    );
  }
}

class LighthouseRoomUpdateTable extends _is.UpdateTable<LighthouseRoomTable> {
  LighthouseRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> hostSecret(String? value) => _is.ColumnValue(
    table.hostSecret,
    value,
  );

  _is.ColumnValue<int, int> hostParticipantId(int? value) => _is.ColumnValue(
    table.hostParticipantId,
    value,
  );

  _is.ColumnValue<_iqz0ydty.LighthouseRoomState, _iqz0ydty.LighthouseRoomState>
  state(_iqz0ydty.LighthouseRoomState value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<int, int> syncCount(int value) => _is.ColumnValue(
    table.syncCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );
}

class LighthouseRoomTable extends _is.Table<int?> {
  LighthouseRoomTable({super.tableRelation})
    : super(tableName: 'lighthouse_room') {
    updateTable = LighthouseRoomUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    hostSecret = _is.ColumnString(
      'hostSecret',
      this,
    );
    hostParticipantId = _is.ColumnInt(
      'hostParticipantId',
      this,
    );
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    syncCount = _is.ColumnInt(
      'syncCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
  }

  late final LighthouseRoomUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString hostSecret;

  late final _is.ColumnInt hostParticipantId;

  late final _is.ColumnEnum<_iqz0ydty.LighthouseRoomState> state;

  late final _is.ColumnInt syncCount;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime endedAt;

  _izwu928i.LighthouseParticipantTable? ___participants;

  _is.ManyRelation<_izwu928i.LighthouseParticipantTable>? _participants;

  _izwu928i.LighthouseParticipantTable get __participants {
    if (___participants != null) return ___participants!;
    ___participants = _is.createRelationTable(
      relationFieldName: '__participants',
      field: LighthouseRoom.t.id,
      foreignField: _izwu928i.LighthouseParticipant.t.roomId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _izwu928i.LighthouseParticipantTable(
            tableRelation: foreignTableRelation,
          ),
    );
    return ___participants!;
  }

  _is.ManyRelation<_izwu928i.LighthouseParticipantTable> get participants {
    if (_participants != null) return _participants!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'participants',
      field: LighthouseRoom.t.id,
      foreignField: _izwu928i.LighthouseParticipant.t.roomId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _izwu928i.LighthouseParticipantTable(
            tableRelation: foreignTableRelation,
          ),
    );
    _participants = _is.ManyRelation<_izwu928i.LighthouseParticipantTable>(
      tableWithRelations: relationTable,
      table: _izwu928i.LighthouseParticipantTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _participants!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    code,
    hostSecret,
    hostParticipantId,
    state,
    syncCount,
    createdAt,
    endedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'participants') {
      return __participants;
    }
    return null;
  }
}

class LighthouseRoomInclude extends _is.IncludeObject {
  LighthouseRoomInclude._({
    _izwu928i.LighthouseParticipantIncludeList? participants,
  }) {
    _participants = participants;
  }

  _izwu928i.LighthouseParticipantIncludeList? _participants;

  @override
  Map<String, _is.Include?> get includes => {'participants': _participants};

  @override
  _is.Table<int?> get table => LighthouseRoom.t;
}

class LighthouseRoomIncludeList extends _is.IncludeList {
  LighthouseRoomIncludeList._({
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LighthouseRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LighthouseRoom.t;
}

class LighthouseRoomRepository {
  const LighthouseRoomRepository._();

  final attach = const LighthouseRoomAttachRepository._();

  final attachRow = const LighthouseRoomAttachRowRepository._();

  /// Returns a list of [LighthouseRoom]s matching the given query parameters.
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
  Future<List<LighthouseRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    _is.Transaction? transaction,
    LighthouseRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LighthouseRoom>(
      where: where?.call(LighthouseRoom.t),
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LighthouseRoom]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LighthouseRoom.t`.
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
  _ida.Stream<List<LighthouseRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    LighthouseRoomInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LighthouseRoom>(
      where: where?.call(LighthouseRoom.t),
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LighthouseRoom] matching the given query parameters.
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
  Future<LighthouseRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    _is.Transaction? transaction,
    LighthouseRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LighthouseRoom>(
      where: where?.call(LighthouseRoom.t),
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LighthouseRoom] by its [id] or null if no such row exists.
  Future<LighthouseRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    LighthouseRoomInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LighthouseRoom>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LighthouseRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [LighthouseRoom]s will have their `id` fields set.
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
  Future<List<LighthouseRoom>> insert(
    _is.DatabaseSession session,
    List<LighthouseRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LighthouseRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LighthouseRoom] and returns the inserted row.
  ///
  /// The returned [LighthouseRoom] will have its `id` field set.
  Future<LighthouseRoom> insertRow(
    _is.DatabaseSession session,
    LighthouseRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LighthouseRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LighthouseRoom]s in the list and returns the resulting rows.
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
  /// The returned [LighthouseRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseRoom>> upsert(
    _is.DatabaseSession session,
    List<LighthouseRoom> rows, {
    required _is.ColumnSelections<LighthouseRoomTable> conflictColumns,
    _is.ColumnSelections<LighthouseRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<LighthouseRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LighthouseRoom>(
      rows,
      conflictColumns: conflictColumns(LighthouseRoom.t),
      updateColumns: updateColumns?.call(LighthouseRoom.t),
      updateWhere: updateWhere?.call(LighthouseRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LighthouseRoom] and returns the resulting row.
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
  /// The returned [LighthouseRoom] will have its `id` field set.
  Future<LighthouseRoom?> upsertRow(
    _is.DatabaseSession session,
    LighthouseRoom row, {
    required _is.ColumnSelections<LighthouseRoomTable> conflictColumns,
    _is.ColumnSelections<LighthouseRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<LighthouseRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LighthouseRoom>(
      row,
      conflictColumns: conflictColumns(LighthouseRoom.t),
      updateColumns: updateColumns?.call(LighthouseRoom.t),
      updateWhere: updateWhere?.call(LighthouseRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [LighthouseRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseRoom>> update(
    _is.DatabaseSession session,
    List<LighthouseRoom> rows, {
    _is.ColumnSelections<LighthouseRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LighthouseRoom>(
      rows,
      columns: columns?.call(LighthouseRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LighthouseRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LighthouseRoom> updateRow(
    _is.DatabaseSession session,
    LighthouseRoom row, {
    _is.ColumnSelections<LighthouseRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LighthouseRoom>(
      row,
      columns: columns?.call(LighthouseRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LighthouseRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LighthouseRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LighthouseRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LighthouseRoom>(
      id,
      columnValues: columnValues(LighthouseRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LighthouseRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LighthouseRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LighthouseRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LighthouseRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LighthouseRoom>(
      columnValues: columnValues(LighthouseRoom.t.updateTable),
      where: where(LighthouseRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LighthouseRoom]s in the list and returns the deleted rows.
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
  Future<List<LighthouseRoom>> delete(
    _is.DatabaseSession session,
    List<LighthouseRoom> rows, {
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LighthouseRoom>(
      rows,
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LighthouseRoom].
  Future<LighthouseRoom> deleteRow(
    _is.DatabaseSession session,
    LighthouseRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LighthouseRoom>(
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
  Future<List<LighthouseRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LighthouseRoomTable> where,
    _is.OrderByBuilder<LighthouseRoomTable>? orderBy,
    _is.OrderByListBuilder<LighthouseRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LighthouseRoom>(
      where: where(LighthouseRoom.t),
      orderBy: orderBy?.call(LighthouseRoom.t),
      orderByList: orderByList?.call(LighthouseRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LighthouseRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LighthouseRoom>(
      where: where?.call(LighthouseRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LighthouseRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LighthouseRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LighthouseRoom>(
      where: where(LighthouseRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class LighthouseRoomAttachRepository {
  const LighthouseRoomAttachRepository._();

  /// Creates a relation between this [LighthouseRoom] and the given [LighthouseParticipant]s
  /// by setting each [LighthouseParticipant]'s foreign key `roomId` to refer to this [LighthouseRoom].
  Future<void> participants(
    _is.DatabaseSession session,
    LighthouseRoom lighthouseRoom,
    List<_izwu928i.LighthouseParticipant> lighthouseParticipant, {
    _is.Transaction? transaction,
  }) async {
    if (lighthouseParticipant.any((e) => e.id == null)) {
      throw ArgumentError.notNull('lighthouseParticipant.id');
    }
    if (lighthouseRoom.id == null) {
      throw ArgumentError.notNull('lighthouseRoom.id');
    }

    var $lighthouseParticipant = lighthouseParticipant
        .map((e) => e.copyWith(roomId: lighthouseRoom.id))
        .toList();
    await session.db.update<_izwu928i.LighthouseParticipant>(
      $lighthouseParticipant,
      columns: [_izwu928i.LighthouseParticipant.t.roomId],
      transaction: transaction,
    );
  }
}

class LighthouseRoomAttachRowRepository {
  const LighthouseRoomAttachRowRepository._();

  /// Creates a relation between this [LighthouseRoom] and the given [LighthouseParticipant]
  /// by setting the [LighthouseParticipant]'s foreign key `roomId` to refer to this [LighthouseRoom].
  Future<void> participants(
    _is.DatabaseSession session,
    LighthouseRoom lighthouseRoom,
    _izwu928i.LighthouseParticipant lighthouseParticipant, {
    _is.Transaction? transaction,
  }) async {
    if (lighthouseParticipant.id == null) {
      throw ArgumentError.notNull('lighthouseParticipant.id');
    }
    if (lighthouseRoom.id == null) {
      throw ArgumentError.notNull('lighthouseRoom.id');
    }

    var $lighthouseParticipant = lighthouseParticipant.copyWith(
      roomId: lighthouseRoom.id,
    );
    await session.db.updateRow<_izwu928i.LighthouseParticipant>(
      $lighthouseParticipant,
      columns: [_izwu928i.LighthouseParticipant.t.roomId],
      transaction: transaction,
    );
  }
}
