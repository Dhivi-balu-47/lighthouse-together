/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'commonlight/commonlight_exception.dart' as _i88zfhvk;
import 'commonlight/contribution.dart' as _ifs6knvf;
import 'commonlight/lighthouse_exception.dart' as _i5qmoi70;
import 'commonlight/lighthouse_join_result.dart' as _iw3n482h;
import 'commonlight/lighthouse_lobby_snapshot.dart' as _iuoqr7m3;
import 'commonlight/lighthouse_participant.dart' as _i8ucyvoc;
import 'commonlight/lighthouse_room.dart' as _iy25nebg;
import 'commonlight/lighthouse_room_state.dart' as _iiruk93x;
import 'commonlight/room_member.dart' as _ie57aoyv;
import 'commonlight/session_room.dart' as _ircv67x0;
import 'future_calls_generated_models/lighthouse_room_cleanup_future_call_delete_ended_room_model.dart'
    as _ikmvqs7o;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'commonlight/commonlight_exception.dart';
export 'commonlight/contribution.dart';
export 'commonlight/lighthouse_exception.dart';
export 'commonlight/lighthouse_join_result.dart';
export 'commonlight/lighthouse_lobby_snapshot.dart';
export 'commonlight/lighthouse_participant.dart';
export 'commonlight/lighthouse_room.dart';
export 'commonlight/lighthouse_room_state.dart';
export 'commonlight/room_member.dart';
export 'commonlight/session_room.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i88zfhvk.CommonlightException>,
          _is.getType<_ifs6knvf.Contribution>,
          _is.getType<_i5qmoi70.LighthouseException>,
          _is.getType<_iw3n482h.LighthouseJoinResult>,
          _is.getType<_iuoqr7m3.LighthouseLobbySnapshot>,
          _is.getType<_i8ucyvoc.LighthouseParticipant>,
          _is.getType<_iy25nebg.LighthouseRoom>,
          _is.getType<_iiruk93x.LighthouseRoomState>,
          _is.getType<_ie57aoyv.RoomMember>,
          _is.getType<_ircv67x0.SessionRoom>,
          _is.getType<
            _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel
          >,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i88zfhvk.CommonlightException?>,
          _is.getType<_ifs6knvf.Contribution?>,
          _is.getType<_i5qmoi70.LighthouseException?>,
          _is.getType<_iw3n482h.LighthouseJoinResult?>,
          _is.getType<_iuoqr7m3.LighthouseLobbySnapshot?>,
          _is.getType<_i8ucyvoc.LighthouseParticipant?>,
          _is.getType<_iy25nebg.LighthouseRoom?>,
          _is.getType<_iiruk93x.LighthouseRoomState?>,
          _is.getType<_ie57aoyv.RoomMember?>,
          _is.getType<_ircv67x0.SessionRoom?>,
          _is.getType<
            _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel?
          >,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_i8ucyvoc.LighthouseParticipant>>,
          _is.getType<List<_i8ucyvoc.LighthouseParticipant>?>,
          _is.getType<List<_ifs6knvf.Contribution>>,
          _is.getType<List<_ifs6knvf.Contribution>?>,
          _is.getType<List<_ie57aoyv.RoomMember>>,
          _is.getType<List<_ie57aoyv.RoomMember>?>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'CommonlightException',
          'Contribution',
          'LighthouseException',
          'LighthouseJoinResult',
          'LighthouseLobbySnapshot',
          'LighthouseParticipant',
          'LighthouseRoom',
          'LighthouseRoomState',
          'RoomMember',
          'SessionRoom',
          'LighthouseRoomCleanupFutureCallDeleteEndedRoomModel',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'contribution',
      dartName: 'Contribution',
      schema: 'public',
      module: 'lighthouse_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionRoomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'roomMemberId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'symbol',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_fk_0',
          columns: ['sessionRoomId'],
          referenceTable: 'session_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_fk_1',
          columns: ['roomMemberId'],
          referenceTable: 'room_member',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'lighthouse_participant',
      dartName: 'LighthouseParticipant',
      schema: 'public',
      module: 'lighthouse_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'participantSecret',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'pendingTapAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'lighthouse_participant_fk_0',
          columns: ['roomId'],
          referenceTable: 'lighthouse_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'lighthouse_room',
      dartName: 'LighthouseRoom',
      schema: 'public',
      module: 'lighthouse_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostSecret',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'hostParticipantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LighthouseRoomState',
          columnDefault: '\'waiting\'',
        ),
        _isp.ColumnDefinition(
          name: 'syncCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'lighthouse_room__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room_member',
      dartName: 'RoomMember',
      schema: 'public',
      module: 'lighthouse_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sessionRoomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'#FFD166\'',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'room_member_fk_0',
          columns: ['sessionRoomId'],
          referenceTable: 'session_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_member__sessionRoomId__authUserId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sessionRoomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'session_room',
      dartName: 'SessionRoom',
      schema: 'public',
      module: 'lighthouse_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'hostAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'prompt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetContributionCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'session_room__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i88zfhvk.CommonlightException) {
      return _i88zfhvk.CommonlightException.fromJson(data) as T;
    }
    if (t == _ifs6knvf.Contribution) {
      return _ifs6knvf.Contribution.fromJson(data) as T;
    }
    if (t == _i5qmoi70.LighthouseException) {
      return _i5qmoi70.LighthouseException.fromJson(data) as T;
    }
    if (t == _iw3n482h.LighthouseJoinResult) {
      return _iw3n482h.LighthouseJoinResult.fromJson(data) as T;
    }
    if (t == _iuoqr7m3.LighthouseLobbySnapshot) {
      return _iuoqr7m3.LighthouseLobbySnapshot.fromJson(data) as T;
    }
    if (t == _i8ucyvoc.LighthouseParticipant) {
      return _i8ucyvoc.LighthouseParticipant.fromJson(data) as T;
    }
    if (t == _iy25nebg.LighthouseRoom) {
      return _iy25nebg.LighthouseRoom.fromJson(data) as T;
    }
    if (t == _iiruk93x.LighthouseRoomState) {
      return _iiruk93x.LighthouseRoomState.fromJson(data) as T;
    }
    if (t == _ie57aoyv.RoomMember) {
      return _ie57aoyv.RoomMember.fromJson(data) as T;
    }
    if (t == _ircv67x0.SessionRoom) {
      return _ircv67x0.SessionRoom.fromJson(data) as T;
    }
    if (t == _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel) {
      return _ikmvqs7o
              .LighthouseRoomCleanupFutureCallDeleteEndedRoomModel.fromJson(
            data,
          )
          as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_i88zfhvk.CommonlightException?>()) {
      return (data != null
              ? _i88zfhvk.CommonlightException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifs6knvf.Contribution?>()) {
      return (data != null ? _ifs6knvf.Contribution.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5qmoi70.LighthouseException?>()) {
      return (data != null
              ? _i5qmoi70.LighthouseException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw3n482h.LighthouseJoinResult?>()) {
      return (data != null
              ? _iw3n482h.LighthouseJoinResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuoqr7m3.LighthouseLobbySnapshot?>()) {
      return (data != null
              ? _iuoqr7m3.LighthouseLobbySnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8ucyvoc.LighthouseParticipant?>()) {
      return (data != null
              ? _i8ucyvoc.LighthouseParticipant.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iy25nebg.LighthouseRoom?>()) {
      return (data != null ? _iy25nebg.LighthouseRoom.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iiruk93x.LighthouseRoomState?>()) {
      return (data != null
              ? _iiruk93x.LighthouseRoomState.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie57aoyv.RoomMember?>()) {
      return (data != null ? _ie57aoyv.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ircv67x0.SessionRoom?>()) {
      return (data != null ? _ircv67x0.SessionRoom.fromJson(data) : null) as T;
    }
    if (t ==
        _is
            .getType<
              _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel?
            >()) {
      return (data != null
              ? _ikmvqs7o
                    .LighthouseRoomCleanupFutureCallDeleteEndedRoomModel.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_i8ucyvoc.LighthouseParticipant>) {
      return (data as List)
              .map((e) => deserialize<_i8ucyvoc.LighthouseParticipant>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_i8ucyvoc.LighthouseParticipant>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i8ucyvoc.LighthouseParticipant>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ifs6knvf.Contribution>) {
      return (data as List)
              .map((e) => deserialize<_ifs6knvf.Contribution>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ifs6knvf.Contribution>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ifs6knvf.Contribution>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ie57aoyv.RoomMember>) {
      return (data as List)
              .map((e) => deserialize<_ie57aoyv.RoomMember>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ie57aoyv.RoomMember>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ie57aoyv.RoomMember>(e))
                    .toList()
              : null)
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i88zfhvk.CommonlightException => 'CommonlightException',
      _ifs6knvf.Contribution => 'Contribution',
      _i5qmoi70.LighthouseException => 'LighthouseException',
      _iw3n482h.LighthouseJoinResult => 'LighthouseJoinResult',
      _iuoqr7m3.LighthouseLobbySnapshot => 'LighthouseLobbySnapshot',
      _i8ucyvoc.LighthouseParticipant => 'LighthouseParticipant',
      _iy25nebg.LighthouseRoom => 'LighthouseRoom',
      _iiruk93x.LighthouseRoomState => 'LighthouseRoomState',
      _ie57aoyv.RoomMember => 'RoomMember',
      _ircv67x0.SessionRoom => 'SessionRoom',
      _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel =>
        'LighthouseRoomCleanupFutureCallDeleteEndedRoomModel',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'lighthouse_ai.',
        '',
      );
    }

    switch (data) {
      case _i88zfhvk.CommonlightException():
        return 'CommonlightException';
      case _ifs6knvf.Contribution():
        return 'Contribution';
      case _i5qmoi70.LighthouseException():
        return 'LighthouseException';
      case _iw3n482h.LighthouseJoinResult():
        return 'LighthouseJoinResult';
      case _iuoqr7m3.LighthouseLobbySnapshot():
        return 'LighthouseLobbySnapshot';
      case _i8ucyvoc.LighthouseParticipant():
        return 'LighthouseParticipant';
      case _iy25nebg.LighthouseRoom():
        return 'LighthouseRoom';
      case _iiruk93x.LighthouseRoomState():
        return 'LighthouseRoomState';
      case _ie57aoyv.RoomMember():
        return 'RoomMember';
      case _ircv67x0.SessionRoom():
        return 'SessionRoom';
      case _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel():
        return 'LighthouseRoomCleanupFutureCallDeleteEndedRoomModel';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CommonlightException') {
      return deserialize<_i88zfhvk.CommonlightException>(data['data']);
    }
    if (dataClassName == 'Contribution') {
      return deserialize<_ifs6knvf.Contribution>(data['data']);
    }
    if (dataClassName == 'LighthouseException') {
      return deserialize<_i5qmoi70.LighthouseException>(data['data']);
    }
    if (dataClassName == 'LighthouseJoinResult') {
      return deserialize<_iw3n482h.LighthouseJoinResult>(data['data']);
    }
    if (dataClassName == 'LighthouseLobbySnapshot') {
      return deserialize<_iuoqr7m3.LighthouseLobbySnapshot>(data['data']);
    }
    if (dataClassName == 'LighthouseParticipant') {
      return deserialize<_i8ucyvoc.LighthouseParticipant>(data['data']);
    }
    if (dataClassName == 'LighthouseRoom') {
      return deserialize<_iy25nebg.LighthouseRoom>(data['data']);
    }
    if (dataClassName == 'LighthouseRoomState') {
      return deserialize<_iiruk93x.LighthouseRoomState>(data['data']);
    }
    if (dataClassName == 'RoomMember') {
      return deserialize<_ie57aoyv.RoomMember>(data['data']);
    }
    if (dataClassName == 'SessionRoom') {
      return deserialize<_ircv67x0.SessionRoom>(data['data']);
    }
    if (dataClassName ==
        'LighthouseRoomCleanupFutureCallDeleteEndedRoomModel') {
      return deserialize<
        _ikmvqs7o.LighthouseRoomCleanupFutureCallDeleteEndedRoomModel
      >(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('lighthouse_ai', this);
    _iacs.Protocol().registerHostProtocol('lighthouse_ai', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ifs6knvf.Contribution:
        return _ifs6knvf.Contribution.t;
      case _i8ucyvoc.LighthouseParticipant:
        return _i8ucyvoc.LighthouseParticipant.t;
      case _iy25nebg.LighthouseRoom:
        return _iy25nebg.LighthouseRoom.t;
      case _ie57aoyv.RoomMember:
        return _ie57aoyv.RoomMember.t;
      case _ircv67x0.SessionRoom:
        return _ircv67x0.SessionRoom.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'lighthouse_ai';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
