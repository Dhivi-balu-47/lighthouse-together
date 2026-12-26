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
import '../commonlight/contribution.dart' as _ifvnvake;

abstract class RoomMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomMember._({
    this.id,
    required this.sessionRoomId,
    required this.displayName,
    String? colorHex,
    DateTime? joinedAt,
    this.contributions,
  }) : colorHex = colorHex ?? '#FFD166',
       joinedAt = joinedAt ?? DateTime.now();

  factory RoomMember({
    int? id,
    required int sessionRoomId,
    required String displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] as int?,
      sessionRoomId: jsonSerialization['sessionRoomId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      colorHex: jsonSerialization['colorHex'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      contributions: jsonSerialization['contributions'] == null
          ? null
          : _imawdavt.Protocol().deserialize<List<_ifvnvake.Contribution>>(
              jsonSerialization['contributions'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int sessionRoomId;

  String displayName;

  String colorHex;

  DateTime joinedAt;

  List<_ifvnvake.Contribution>? contributions;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomMember copyWith({
    int? id,
    int? sessionRoomId,
    String? displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions =
        const _isc.$UndefinedList<_ifvnvake.Contribution>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id,
      'sessionRoomId': sessionRoomId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    int? id,
    required int sessionRoomId,
    required String displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions,
  }) : super._(
         id: id,
         sessionRoomId: sessionRoomId,
         displayName: displayName,
         colorHex: colorHex,
         joinedAt: joinedAt,
         contributions: contributions,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomMember copyWith({
    Object? id = _Undefined,
    int? sessionRoomId,
    String? displayName,
    String? colorHex,
    DateTime? joinedAt,
    List<_ifvnvake.Contribution>? contributions =
        const _isc.$UndefinedList<_ifvnvake.Contribution>(),
  }) {
    return RoomMember(
      id: id is int? ? id : this.id,
      sessionRoomId: sessionRoomId ?? this.sessionRoomId,
      displayName: displayName ?? this.displayName,
      colorHex: colorHex ?? this.colorHex,
      joinedAt: joinedAt ?? this.joinedAt,
      contributions: contributions is _isc.UndefinedSentinel
          ? this.contributions?.map((e0) => e0.copyWith()).toList()
          : contributions,
    );
  }
}
