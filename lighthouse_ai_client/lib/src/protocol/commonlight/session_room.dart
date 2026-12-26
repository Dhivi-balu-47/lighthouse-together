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
import '../commonlight/room_member.dart' as _i02gibil;

abstract class SessionRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SessionRoom._({
    this.id,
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
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      prompt: jsonSerialization['prompt'] as String,
      targetContributionCount:
          jsonSerialization['targetContributionCount'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      members: jsonSerialization['members'] == null
          ? null
          : _imawdavt.Protocol().deserialize<List<_i02gibil.RoomMember>>(
              jsonSerialization['members'],
            ),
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

  String code;

  String title;

  String prompt;

  int targetContributionCount;

  bool isActive;

  DateTime createdAt;

  List<_i02gibil.RoomMember>? members;

  List<_ifvnvake.Contribution>? contributions;

  /// Returns a shallow copy of this [SessionRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SessionRoom copyWith({
    int? id,
    String? code,
    String? title,
    String? prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members =
        const _isc.$UndefinedList<_i02gibil.RoomMember>(),
    List<_ifvnvake.Contribution>? contributions =
        const _isc.$UndefinedList<_ifvnvake.Contribution>(),
  });
  @override
  Map<String, dynamic> toJson() {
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SessionRoomImpl extends SessionRoom {
  _SessionRoomImpl({
    int? id,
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
  @_isc.useResult
  @override
  SessionRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    String? prompt,
    int? targetContributionCount,
    bool? isActive,
    DateTime? createdAt,
    List<_i02gibil.RoomMember>? members =
        const _isc.$UndefinedList<_i02gibil.RoomMember>(),
    List<_ifvnvake.Contribution>? contributions =
        const _isc.$UndefinedList<_ifvnvake.Contribution>(),
  }) {
    return SessionRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      prompt: prompt ?? this.prompt,
      targetContributionCount:
          targetContributionCount ?? this.targetContributionCount,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      members: members is _isc.UndefinedSentinel
          ? this.members?.map((e0) => e0.copyWith()).toList()
          : members,
      contributions: contributions is _isc.UndefinedSentinel
          ? this.contributions?.map((e0) => e0.copyWith()).toList()
          : contributions,
    );
  }
}
