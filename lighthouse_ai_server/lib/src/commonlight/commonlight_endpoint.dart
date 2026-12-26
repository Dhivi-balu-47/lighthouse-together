import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class CommonlightEndpoint extends Endpoint {
  static const _joinCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();
  static final _colorPattern = RegExp(r'^#[0-9a-fA-F]{6}$');

  @override
  bool get requireLogin => true;

  Future<SessionRoom> createRoom(
    Session session,
    String title,
    String prompt, {
    int targetContributionCount = 5,
  }) async {
    final authUserId = _authenticatedUserId(session);
    final normalizedTitle = title.trim();
    final normalizedPrompt = prompt.trim();

    if (normalizedTitle.isEmpty || normalizedTitle.length > 80) {
      throw _error('invalidTitle', 'Title must be between 1 and 80 characters.');
    }
    if (normalizedPrompt.isEmpty || normalizedPrompt.length > 280) {
      throw _error(
        'invalidPrompt',
        'Prompt must be between 1 and 280 characters.',
      );
    }
    if (targetContributionCount < 1 || targetContributionCount > 100) {
      throw _error(
        'invalidTarget',
        'Contribution target must be between 1 and 100.',
      );
    }

    return SessionRoom.db.insertRow(
      session,
      SessionRoom(
        hostAuthUserId: authUserId,
        code: _newJoinCode(),
        title: normalizedTitle,
        prompt: normalizedPrompt,
        targetContributionCount: targetContributionCount,
      ),
    );
  }

  Future<RoomMember> joinRoom(
    Session session,
    String code,
    String displayName,
    String colorHex,
  ) async {
    final authUserId = _authenticatedUserId(session);
    final normalizedCode = code.trim().toUpperCase();
    final normalizedDisplayName = displayName.trim();
    final normalizedColor = colorHex.trim();

    if (normalizedDisplayName.isEmpty || normalizedDisplayName.length > 40) {
      throw _error(
        'invalidDisplayName',
        'Display name must be between 1 and 40 characters.',
      );
    }
    if (!_colorPattern.hasMatch(normalizedColor)) {
      throw _error('invalidColor', 'Color must be a six-digit hex color.');
    }

    final room = await SessionRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalizedCode),
    );
    if (room == null) {
      throw _error('roomNotFound', 'No room matches that join code.');
    }
    if (!room.isActive) {
      throw _error('roomEnded', 'This room has ended.');
    }

    final roomId = _roomId(room);
    final existingMember = await RoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionRoomId.equals(roomId) & t.authUserId.equals(authUserId),
    );
    if (existingMember != null) {
      return RoomMember.db.updateRow(
        session,
        existingMember.copyWith(
          displayName: normalizedDisplayName,
          colorHex: normalizedColor,
        ),
      );
    }

    return RoomMember.db.insertRow(
      session,
      RoomMember(
        sessionRoomId: roomId,
        authUserId: authUserId,
        displayName: normalizedDisplayName,
        colorHex: normalizedColor,
      ),
    );
  }

  Future<Contribution> submitContribution(
    Session session,
    int roomId,
    String body,
    String symbol,
  ) async {
    final authUserId = _authenticatedUserId(session);
    final normalizedBody = body.trim();
    final normalizedSymbol = symbol.trim();

    if (normalizedBody.isEmpty || normalizedBody.length > 280) {
      throw _error(
        'invalidContribution',
        'Contribution must be between 1 and 280 characters.',
      );
    }
    if (normalizedSymbol.isEmpty || normalizedSymbol.length > 32) {
      throw _error('invalidSymbol', 'Symbol must be between 1 and 32 characters.');
    }

    final room = await SessionRoom.db.findById(session, roomId);
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }
    if (!room.isActive) {
      throw _error('roomEnded', 'This room has ended.');
    }

    final member = await _findMember(session, roomId, authUserId);
    if (member == null) {
      throw _error('notAMember', 'Join this room before contributing.');
    }

    return Contribution.db.insertRow(
      session,
      Contribution(
        sessionRoomId: roomId,
        roomMemberId: member.id ?? (throw StateError('Persisted member has no id.')),
        body: normalizedBody,
        symbol: normalizedSymbol,
      ),
    );
  }

  Future<SessionRoom> getRoomDetails(Session session, int roomId) async {
    final authUserId = _authenticatedUserId(session);
    final room = await SessionRoom.db.findById(
      session,
      roomId,
      include: SessionRoom.include(
        members: RoomMember.includeList(orderBy: (t) => t.joinedAt),
        contributions: Contribution.includeList(orderBy: (t) => t.createdAt),
      ),
    );
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }

    await _requireHostOrMember(session, room, authUserId);
    return room;
  }

  Future<SessionRoom> endRoom(Session session, int roomId) async {
    final authUserId = _authenticatedUserId(session);
    final room = await SessionRoom.db.findById(session, roomId);
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }
    if (room.hostAuthUserId != authUserId) {
      throw _error('notRoomHost', 'Only the room host can end this room.');
    }
    if (!room.isActive) {
      return room;
    }

    return SessionRoom.db.updateRow(
      session,
      room.copyWith(isActive: false),
    );
  }

  UuidValue _authenticatedUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw _error('unauthenticated', 'Sign in to use Commonlight.');
    }
    return authUserId;
  }

  Future<RoomMember?> _findMember(
    Session session,
    int roomId,
    UuidValue authUserId,
  ) {
    return RoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionRoomId.equals(roomId) & t.authUserId.equals(authUserId),
    );
  }

  Future<void> _requireHostOrMember(
    Session session,
    SessionRoom room,
    UuidValue authUserId,
  ) async {
    if (room.hostAuthUserId == authUserId) {
      return;
    }

    final member = await _findMember(session, _roomId(room), authUserId);
    if (member == null) {
      throw _error('notAMember', 'Join this room to view its details.');
    }
  }

  int _roomId(SessionRoom room) {
    return room.id ?? (throw StateError('Persisted room has no id.'));
  }

  String _newJoinCode() {
    return List.generate(
      8,
      (_) => _joinCodeAlphabet[_random.nextInt(_joinCodeAlphabet.length)],
    ).join();
  }

  CommonlightException _error(String code, String message) {
    return CommonlightException(code: code, message: message);
  }
}
