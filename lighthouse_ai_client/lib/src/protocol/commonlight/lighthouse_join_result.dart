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
import '../commonlight/lighthouse_room.dart' as _i48wtc5f;

abstract class LighthouseJoinResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LighthouseJoinResult._({
    required this.room,
    required this.participant,
    required this.participantToken,
    this.hostToken,
  });

  factory LighthouseJoinResult({
    required _i48wtc5f.LighthouseRoom room,
    required _izwu928i.LighthouseParticipant participant,
    required String participantToken,
    String? hostToken,
  }) = _LighthouseJoinResultImpl;

  factory LighthouseJoinResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LighthouseJoinResult(
      room: _imawdavt.Protocol().deserialize<_i48wtc5f.LighthouseRoom>(
        jsonSerialization['room'],
      ),
      participant: _imawdavt.Protocol()
          .deserialize<_izwu928i.LighthouseParticipant>(
            jsonSerialization['participant'],
          ),
      participantToken: jsonSerialization['participantToken'] as String,
      hostToken: jsonSerialization['hostToken'] as String?,
    );
  }

  _i48wtc5f.LighthouseRoom room;

  _izwu928i.LighthouseParticipant participant;

  String participantToken;

  String? hostToken;

  /// Returns a shallow copy of this [LighthouseJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LighthouseJoinResult copyWith({
    _i48wtc5f.LighthouseRoom? room,
    _izwu928i.LighthouseParticipant? participant,
    String? participantToken,
    String? hostToken,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LighthouseJoinResult',
      'room': room.toJson(),
      'participant': participant.toJson(),
      'participantToken': participantToken,
      if (hostToken != null) 'hostToken': hostToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LighthouseJoinResult',
      'room': room.toJsonForProtocol(),
      'participant': participant.toJsonForProtocol(),
      'participantToken': participantToken,
      if (hostToken != null) 'hostToken': hostToken,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LighthouseJoinResultImpl extends LighthouseJoinResult {
  _LighthouseJoinResultImpl({
    required _i48wtc5f.LighthouseRoom room,
    required _izwu928i.LighthouseParticipant participant,
    required String participantToken,
    String? hostToken,
  }) : super._(
         room: room,
         participant: participant,
         participantToken: participantToken,
         hostToken: hostToken,
       );

  /// Returns a shallow copy of this [LighthouseJoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LighthouseJoinResult copyWith({
    _i48wtc5f.LighthouseRoom? room,
    _izwu928i.LighthouseParticipant? participant,
    String? participantToken,
    Object? hostToken = _Undefined,
  }) {
    return LighthouseJoinResult(
      room: room ?? this.room.copyWith(),
      participant: participant ?? this.participant.copyWith(),
      participantToken: participantToken ?? this.participantToken,
      hostToken: hostToken is String? ? hostToken : this.hostToken,
    );
  }
}
