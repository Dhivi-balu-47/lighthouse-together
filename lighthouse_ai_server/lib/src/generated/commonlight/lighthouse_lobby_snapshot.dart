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
import 'package:lighthouse_ai_server/src/generated/protocol.dart' as _i9tcty0h;
import 'package:serverpod/serverpod.dart' as _is;
import '../commonlight/lighthouse_participant.dart' as _izwu928i;
import '../commonlight/lighthouse_room.dart' as _i48wtc5f;

abstract class LighthouseLobbySnapshot
    implements _is.SerializableModel, _is.ProtocolSerialization {
  LighthouseLobbySnapshot._({
    this.room,
    required this.participants,
    int? pendingTapCount,
  }) : pendingTapCount = pendingTapCount ?? 0;

  factory LighthouseLobbySnapshot({
    _i48wtc5f.LighthouseRoom? room,
    required List<_izwu928i.LighthouseParticipant> participants,
    int? pendingTapCount,
  }) = _LighthouseLobbySnapshotImpl;

  factory LighthouseLobbySnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LighthouseLobbySnapshot(
      room: jsonSerialization['room'] == null
          ? null
          : _i9tcty0h.Protocol().deserialize<_i48wtc5f.LighthouseRoom>(
              jsonSerialization['room'],
            ),
      participants: _i9tcty0h.Protocol()
          .deserialize<List<_izwu928i.LighthouseParticipant>>(
            jsonSerialization['participants'],
          ),
      pendingTapCount: jsonSerialization['pendingTapCount'] as int?,
    );
  }

  _i48wtc5f.LighthouseRoom? room;

  List<_izwu928i.LighthouseParticipant> participants;

  int pendingTapCount;

  /// Returns a shallow copy of this [LighthouseLobbySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LighthouseLobbySnapshot copyWith({
    _i48wtc5f.LighthouseRoom? room =
        const _UndefinedLighthouseLobbySnapshot$room(),
    List<_izwu928i.LighthouseParticipant>? participants,
    int? pendingTapCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LighthouseLobbySnapshot',
      if (room != null) 'room': room?.toJson(),
      'participants': participants.toJson(valueToJson: (v) => v.toJson()),
      'pendingTapCount': pendingTapCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LighthouseLobbySnapshot',
      if (room != null) 'room': room?.toJsonForProtocol(),
      'participants': participants.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'pendingTapCount': pendingTapCount,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedLighthouseLobbySnapshot$room extends _is.UndefinedSentinel
    implements _i48wtc5f.LighthouseRoom {
  const _UndefinedLighthouseLobbySnapshot$room();
}

class _LighthouseLobbySnapshotImpl extends LighthouseLobbySnapshot {
  _LighthouseLobbySnapshotImpl({
    _i48wtc5f.LighthouseRoom? room,
    required List<_izwu928i.LighthouseParticipant> participants,
    int? pendingTapCount,
  }) : super._(
         room: room,
         participants: participants,
         pendingTapCount: pendingTapCount,
       );

  /// Returns a shallow copy of this [LighthouseLobbySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LighthouseLobbySnapshot copyWith({
    _i48wtc5f.LighthouseRoom? room =
        const _UndefinedLighthouseLobbySnapshot$room(),
    List<_izwu928i.LighthouseParticipant>? participants,
    int? pendingTapCount,
  }) {
    return LighthouseLobbySnapshot(
      room: room is _is.UndefinedSentinel ? this.room?.copyWith() : room,
      participants:
          participants ?? this.participants.map((e0) => e0.copyWith()).toList(),
      pendingTapCount: pendingTapCount ?? this.pendingTapCount,
    );
  }
}
