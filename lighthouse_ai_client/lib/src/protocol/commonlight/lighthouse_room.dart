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
import 'package:lighthouse_ai_client/src/protocol/protocol.dart' as _imawdavt;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../commonlight/lighthouse_participant.dart' as _izwu928i;
import '../commonlight/lighthouse_room_state.dart' as _iqz0ydty;

abstract class LighthouseRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LighthouseRoom._({
    this.id,
    required this.code,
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
      hostParticipantId: jsonSerialization['hostParticipantId'] as int?,
      state: jsonSerialization['state'] == null
          ? null
          : _iqz0ydty.LighthouseRoomState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      syncCount: jsonSerialization['syncCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      participants: jsonSerialization['participants'] == null
          ? null
          : _imawdavt.Protocol()
                .deserialize<List<_izwu928i.LighthouseParticipant>>(
                  jsonSerialization['participants'],
                ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  int? hostParticipantId;

  _iqz0ydty.LighthouseRoomState state;

  int syncCount;

  DateTime createdAt;

  DateTime? endedAt;

  List<_izwu928i.LighthouseParticipant>? participants;

  /// Returns a shallow copy of this [LighthouseRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LighthouseRoom copyWith({
    int? id,
    String? code,
    int? hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    List<_izwu928i.LighthouseParticipant>? participants =
        const _isc.$UndefinedList<_izwu928i.LighthouseParticipant>(),
  });
  @override
  Map<String, dynamic> toJson() {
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LighthouseRoomImpl extends LighthouseRoom {
  _LighthouseRoomImpl({
    int? id,
    required String code,
    int? hostParticipantId,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt,
    List<_izwu928i.LighthouseParticipant>? participants,
  }) : super._(
         id: id,
         code: code,
         hostParticipantId: hostParticipantId,
         state: state,
         syncCount: syncCount,
         createdAt: createdAt,
         endedAt: endedAt,
         participants: participants,
       );

  /// Returns a shallow copy of this [LighthouseRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LighthouseRoom copyWith({
    Object? id = _Undefined,
    String? code,
    Object? hostParticipantId = _Undefined,
    _iqz0ydty.LighthouseRoomState? state,
    int? syncCount,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    List<_izwu928i.LighthouseParticipant>? participants =
        const _isc.$UndefinedList<_izwu928i.LighthouseParticipant>(),
  }) {
    return LighthouseRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostParticipantId: hostParticipantId is int?
          ? hostParticipantId
          : this.hostParticipantId,
      state: state ?? this.state,
      syncCount: syncCount ?? this.syncCount,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
      participants: participants is _isc.UndefinedSentinel
          ? this.participants?.map((e0) => e0.copyWith()).toList()
          : participants,
    );
  }
}
