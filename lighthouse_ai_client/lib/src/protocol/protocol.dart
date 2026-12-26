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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i88zfhvk.CommonlightException>,
          _isc.getType<_ifs6knvf.Contribution>,
          _isc.getType<_i5qmoi70.LighthouseException>,
          _isc.getType<_iw3n482h.LighthouseJoinResult>,
          _isc.getType<_iuoqr7m3.LighthouseLobbySnapshot>,
          _isc.getType<_i8ucyvoc.LighthouseParticipant>,
          _isc.getType<_iy25nebg.LighthouseRoom>,
          _isc.getType<_iiruk93x.LighthouseRoomState>,
          _isc.getType<_ie57aoyv.RoomMember>,
          _isc.getType<_ircv67x0.SessionRoom>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i88zfhvk.CommonlightException?>,
          _isc.getType<_ifs6knvf.Contribution?>,
          _isc.getType<_i5qmoi70.LighthouseException?>,
          _isc.getType<_iw3n482h.LighthouseJoinResult?>,
          _isc.getType<_iuoqr7m3.LighthouseLobbySnapshot?>,
          _isc.getType<_i8ucyvoc.LighthouseParticipant?>,
          _isc.getType<_iy25nebg.LighthouseRoom?>,
          _isc.getType<_iiruk93x.LighthouseRoomState?>,
          _isc.getType<_ie57aoyv.RoomMember?>,
          _isc.getType<_ircv67x0.SessionRoom?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_i8ucyvoc.LighthouseParticipant>>,
          _isc.getType<List<_i8ucyvoc.LighthouseParticipant>?>,
          _isc.getType<List<_ifs6knvf.Contribution>>,
          _isc.getType<List<_ifs6knvf.Contribution>?>,
          _isc.getType<List<_ie57aoyv.RoomMember>>,
          _isc.getType<List<_ie57aoyv.RoomMember>?>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_i88zfhvk.CommonlightException?>()) {
      return (data != null
              ? _i88zfhvk.CommonlightException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifs6knvf.Contribution?>()) {
      return (data != null ? _ifs6knvf.Contribution.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5qmoi70.LighthouseException?>()) {
      return (data != null
              ? _i5qmoi70.LighthouseException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw3n482h.LighthouseJoinResult?>()) {
      return (data != null
              ? _iw3n482h.LighthouseJoinResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuoqr7m3.LighthouseLobbySnapshot?>()) {
      return (data != null
              ? _iuoqr7m3.LighthouseLobbySnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8ucyvoc.LighthouseParticipant?>()) {
      return (data != null
              ? _i8ucyvoc.LighthouseParticipant.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iy25nebg.LighthouseRoom?>()) {
      return (data != null ? _iy25nebg.LighthouseRoom.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iiruk93x.LighthouseRoomState?>()) {
      return (data != null
              ? _iiruk93x.LighthouseRoomState.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie57aoyv.RoomMember?>()) {
      return (data != null ? _ie57aoyv.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ircv67x0.SessionRoom?>()) {
      return (data != null ? _ircv67x0.SessionRoom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_i8ucyvoc.LighthouseParticipant>) {
      return (data as List)
              .map((e) => deserialize<_i8ucyvoc.LighthouseParticipant>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i8ucyvoc.LighthouseParticipant>?>()) {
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
    if (t == _isc.getType<List<_ifs6knvf.Contribution>?>()) {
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
    if (t == _isc.getType<List<_ie57aoyv.RoomMember>?>()) {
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('lighthouse_ai', this);
    _iacc.Protocol().registerHostProtocol('lighthouse_ai', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
