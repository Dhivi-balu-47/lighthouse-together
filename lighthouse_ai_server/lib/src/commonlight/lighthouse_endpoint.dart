import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/endpoints.dart' show ServerpodFutureCallsGetter;
import '../generated/protocol.dart';

class LighthouseEndpoint extends Endpoint {
  static const _joinCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _lobbyChannelPrefix = 'lighthouse-lobby-';
  static const _endedRoomRetention = Duration(minutes: 10);
  static final _random = Random.secure();
  static final _nicknamePattern = RegExp(
    r"[A-Za-z0-9À-ÖØ-öø-ÿ' _-]",
    unicode: true,
  );
  static final _roomCodePattern = RegExp(
    r'^[ABCDEFGHJKLMNPQRSTUVWXYZ23456789]{8}$',
  );

  @override
  bool get requireLogin => false;

  Future<LighthouseJoinResult> createRoom(
    Session session,
    String nickname,
  ) async {
    final normalizedNickname = nickname.trim();
    _validateNickname(normalizedNickname);

    return session.db.transaction((transaction) async {
      final code = await _createUniqueCode(session, transaction);
      final hostToken = _newHostToken();
      var room = await LighthouseRoom.db.insertRow(
        session,
        LighthouseRoom(
          code: code,
          hostSecret: hostToken,
          state: LighthouseRoomState.waiting,
        ),
        transaction: transaction,
      );
      final roomId = room.id ?? (throw StateError('Persisted room has no id.'));

      final host = await LighthouseParticipant.db.insertRow(
        session,
        LighthouseParticipant(
          roomId: roomId,
          nickname: normalizedNickname,
          isHost: true,
        ),
        transaction: transaction,
      );
      final hostId =
          host.id ?? (throw StateError('Persisted participant has no id.'));

      room = await LighthouseRoom.db.updateRow(
        session,
        room.copyWith(hostParticipantId: hostId),
        transaction: transaction,
      );

      return LighthouseJoinResult(
        room: room,
        participant: host,
        hostToken: hostToken,
      );
    });
  }

  Future<LighthouseJoinResult> joinRoom(
    Session session,
    String code,
    String nickname,
  ) async {
    final normalizedCode = code.trim().toUpperCase();
    final normalizedNickname = nickname.trim();

    if (!_roomCodePattern.hasMatch(normalizedCode)) {
      throw LighthouseException(
        code: 'invalidRoomCode',
        message: 'Enter an 8-character room code.',
      );
    }
    _validateNickname(normalizedNickname);

    final room = await LighthouseRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalizedCode),
    );
    if (room == null) {
      throw LighthouseException(
        code: 'roomNotFound',
        message: 'No room matches that code.',
      );
    }
    if (room.state == LighthouseRoomState.ended) {
      throw LighthouseException(
        code: 'roomEnded',
        message: 'That room has ended.',
      );
    }

    final roomId = room.id ?? (throw StateError('Persisted room has no id.'));
    final participant = await LighthouseParticipant.db.insertRow(
      session,
      LighthouseParticipant(
        roomId: roomId,
        nickname: normalizedNickname,
        isHost: false,
      ),
    );

    await _publishLobby(session, roomId);
    return LighthouseJoinResult(
      room: room,
      participant: participant,
      hostToken: null,
    );
  }

  Stream<LighthouseLobbySnapshot> watchLobby(
    Session session,
    int roomId,
    int participantId,
  ) async* {
    final updates = session.messages.createStream<LighthouseLobbySnapshot>(
      _lobbyChannel(roomId),
    );
    yield await _loadLobbySnapshot(session, roomId, participantId);
    yield* updates;
  }

  Future<LighthouseLobbySnapshot> startRoom(
    Session session,
    int roomId,
    int participantId,
    String hostToken,
  ) async {
    await session.db.transaction((transaction) async {
      final room = await _requireHost(
        session,
        roomId,
        participantId,
        hostToken,
        transaction,
      );
      if (room.state == LighthouseRoomState.ended) {
        throw _error('roomEnded', 'This room has already ended.');
      }
      if (room.state == LighthouseRoomState.live) return;
      await LighthouseRoom.db.updateRow(
        session,
        room.copyWith(state: LighthouseRoomState.live),
        transaction: transaction,
      );
    });
    return _publishLobby(session, roomId);
  }

  Future<LighthouseLobbySnapshot> endRoom(
    Session session,
    int roomId,
    int participantId,
    String hostToken,
  ) async {
    await session.db.transaction((transaction) async {
      final room = await _requireHost(
        session,
        roomId,
        participantId,
        hostToken,
        transaction,
      );
      if (room.state != LighthouseRoomState.ended) {
        await LighthouseRoom.db.updateRow(
          session,
          room.copyWith(
            state: LighthouseRoomState.ended,
            endedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
      }
    });
    final snapshot = await _publishLobby(session, roomId);
    final futureCalls = session.server.serverpod.futureCalls;
    await futureCalls
        .callWithDelay(
          _endedRoomRetention,
          identifier: 'lighthouse-room-$roomId',
        )
        .lighthouseRoomCleanup
        .deleteEndedRoom(roomId);
    return snapshot;
  }

  Future<LighthouseRoom> _requireHost(
    Session session,
    int roomId,
    int participantId,
    String hostToken,
    Transaction transaction,
  ) async {
    final room = await LighthouseRoom.db.findById(
      session,
      roomId,
      transaction: transaction,
      lockMode: LockMode.forUpdate,
    );
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }
    final isHostParticipant = await LighthouseParticipant.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(participantId) &
          t.roomId.equals(roomId) &
          t.isHost.equals(true),
      transaction: transaction,
    );
    if (isHostParticipant == null ||
        room.hostSecret == null ||
        room.hostSecret != hostToken) {
      throw _error('notRoomHost', 'Only the room host can change this room.');
    }
    return room;
  }

  Future<LighthouseLobbySnapshot> _loadLobbySnapshot(
    Session session,
    int roomId,
    int participantId,
  ) async {
    final room = await LighthouseRoom.db.findById(session, roomId);
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }
    final participant = await LighthouseParticipant.db.findFirstRow(
      session,
      where: (t) => t.id.equals(participantId) & t.roomId.equals(roomId),
    );
    if (participant == null) {
      throw _error('notARoomParticipant', 'Join this room to view the lobby.');
    }
    final participants = await LighthouseParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );
    return LighthouseLobbySnapshot(room: room, participants: participants);
  }

  Future<LighthouseLobbySnapshot> _publishLobby(
    Session session,
    int roomId,
  ) async {
    final room = await LighthouseRoom.db.findById(session, roomId);
    if (room == null) {
      throw _error('roomNotFound', 'Room not found.');
    }
    final participants = await LighthouseParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );
    final snapshot = LighthouseLobbySnapshot(
      room: room,
      participants: participants,
    );
    await session.messages.postMessage(_lobbyChannel(roomId), snapshot);
    return snapshot;
  }

  String _lobbyChannel(int roomId) => '$_lobbyChannelPrefix$roomId';

  String _newHostToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  LighthouseException _error(String code, String message) {
    return LighthouseException(code: code, message: message);
  }

  void _validateNickname(String nickname) {
    if (nickname.isEmpty || nickname.length > 24) {
      throw LighthouseException(
        code: 'invalidNickname',
        message: 'Nickname must be 1 to 24 characters.',
      );
    }
    for (final rune in nickname.runes) {
      final char = String.fromCharCode(rune);
      if (!_nicknamePattern.hasMatch(char)) {
        throw LighthouseException(
          code: 'invalidNickname',
          message:
              'Use only letters, numbers, spaces, apostrophes, hyphen or underscore.',
        );
      }
    }
  }

  Future<String> _createUniqueCode(
    Session session,
    Transaction transaction,
  ) async {
    for (var attempt = 0; attempt < 20; attempt++) {
      final code = List.generate(
        8,
        (_) => _joinCodeAlphabet[_random.nextInt(_joinCodeAlphabet.length)],
      ).join();
      final existing = await LighthouseRoom.db.findFirstRow(
        session,
        where: (t) => t.code.equals(code),
        transaction: transaction,
      );
      if (existing == null) return code;
    }
    throw LighthouseException(
      code: 'codeUnavailable',
      message: 'Could not create a unique room code. Try again.',
    );
  }
}
