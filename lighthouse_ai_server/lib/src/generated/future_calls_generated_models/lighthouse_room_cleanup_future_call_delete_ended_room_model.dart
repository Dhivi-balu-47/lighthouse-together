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
import 'package:serverpod/serverpod.dart' as _is;

abstract class LighthouseRoomCleanupFutureCallDeleteEndedRoomModel
    implements _is.SerializableModel, _is.ProtocolSerialization {
  LighthouseRoomCleanupFutureCallDeleteEndedRoomModel._({required this.roomId});

  factory LighthouseRoomCleanupFutureCallDeleteEndedRoomModel({
    required int roomId,
  }) = _LighthouseRoomCleanupFutureCallDeleteEndedRoomModelImpl;

  factory LighthouseRoomCleanupFutureCallDeleteEndedRoomModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LighthouseRoomCleanupFutureCallDeleteEndedRoomModel(
      roomId: jsonSerialization['roomId'] as int,
    );
  }

  int roomId;

  /// Returns a shallow copy of this [LighthouseRoomCleanupFutureCallDeleteEndedRoomModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LighthouseRoomCleanupFutureCallDeleteEndedRoomModel copyWith({int? roomId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LighthouseRoomCleanupFutureCallDeleteEndedRoomModel',
      'roomId': roomId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _LighthouseRoomCleanupFutureCallDeleteEndedRoomModelImpl
    extends LighthouseRoomCleanupFutureCallDeleteEndedRoomModel {
  _LighthouseRoomCleanupFutureCallDeleteEndedRoomModelImpl({
    required int roomId,
  }) : super._(roomId: roomId);

  /// Returns a shallow copy of this [LighthouseRoomCleanupFutureCallDeleteEndedRoomModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LighthouseRoomCleanupFutureCallDeleteEndedRoomModel copyWith({int? roomId}) {
    return LighthouseRoomCleanupFutureCallDeleteEndedRoomModel(
      roomId: roomId ?? this.roomId,
    );
  }
}
