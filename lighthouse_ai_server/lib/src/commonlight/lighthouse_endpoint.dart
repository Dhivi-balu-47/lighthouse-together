import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/endpoints.dart' show ServerpodFutureCallsGetter;
import '../generated/protocol.dart';

class LighthouseEndpoint extends Endpoint {
  static const _joinCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const _lobbyChannelPrefix = 'lighthouse-lobby-';
  static const _endedRoomRetention = Duration(minutes: 10);
  static const _tapWindow = Duration(seconds: 1);
  static const _targetSyncCount = 5;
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
      final hostToken = _newSecretToken();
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

      final participantToken = _newSecretToken();
      final host = await LighthouseParticipant.db.insertRow(
        session,
        LighthouseParticipant(
          roomId: roomId,
          nickname: normalizedNickname,
          participantSecret: participantToken,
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
        participantToken: participantToken,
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
    final participantToken = _newSecretToken();
    final participant = await LighthouseParticipant.db.insertRow(
      session,
      LighthouseParticipant(
        roomId: roomId,
        nickname: normalizedNickname,
        participantSecret: participantToken,
        isHost: false,
      ),
    );

    await _publishLobby(session, roomId);
    return LighthouseJoinResult(
      room: room,
      participant: participant,
      participantToken: participantToken,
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

  Future<bool> tapLighthouse(
    Session session,
    int roomId,
    int participantId,
    String participantToken,
  ) async {
    var syncCompleted = false;
    await session.db.transaction((transaction) async {
      var room = await LighthouseRoom.db.findById(
        session,
        roomId,
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (room == null) {
        throw _error('roomNotFound', 'Room not found.');
      }
      if (room.state != LighthouseRoomState.live) {
        throw _error('roomNotLive', 'The room is not live.');
      }
      if (room.syncCount >= _targetSyncCount) {
        throw _error('roundComplete', 'The tap round is already complete.');
      }

      final participants = await LighthouseParticipant.db.find(
        session,
        where: (t) => t.roomId.equals(roomId),
        transaction: transaction,
      );
      final participantIndex = participants.indexWhere(
        (participant) => participant.id == participantId,
      );
      if (participantIndex == -1) {
        throw _error(
          'notARoomParticipant',
          'Join this room before tapping.',
        );
      }
      if (participants[participantIndex].participantSecret !=
          participantToken) {
        throw _error(
          'notARoomParticipant',
          'Join this room before tapping.',
        );
      }

      final now = DateTime.now().toUtc();
      final pendingTaps = participants
          .where((participant) => participant.pendingTapAt != null)
          .toList();
      if (pendingTaps.isNotEmpty) {
        final earliestTap = pendingTaps
            .map((participant) => participant.pendingTapAt!)
            .reduce((first, next) => first.isBefore(next) ? first : next);
        if (now.difference(earliestTap) > _tapWindow) {
          for (var index = 0; index < participants.length; index++) {
            final participant = participants[index];
            if (participant.pendingTapAt != null) {
              participants[index] = await LighthouseParticipant.db.updateRow(
                session,
                participant.copyWith(pendingTapAt: null),
                transaction: transaction,
              );
            }
          }
        }
      }

      var participant = participants[participantIndex];
      if (participant.pendingTapAt != null) {
        return room.syncCount;
      }

      participant = await LighthouseParticipant.db.updateRow(
        session,
        participant.copyWith(pendingTapAt: now),
        transaction: transaction,
      );
      participants[participantIndex] = participant;

      if (participants.every(
        (participant) => participant.pendingTapAt != null,
      )) {
        final tapTimes = participants
            .map((participant) => participant.pendingTapAt!)
            .toList();
        final earliestTap = tapTimes.reduce(
          (first, next) => first.isBefore(next) ? first : next,
        );
        final latestTap = tapTimes.reduce(
          (first, next) => first.isAfter(next) ? first : next,
        );
        if (latestTap.difference(earliestTap) <= _tapWindow) {
          room = await LighthouseRoom.db.updateRow(
            session,
            room.copyWith(syncCount: room.syncCount + 1),
            transaction: transaction,
          );
          syncCompleted = true;
          for (var index = 0; index < participants.length; index++) {
            participants[index] = await LighthouseParticipant.db.updateRow(
              session,
              participants[index].copyWith(pendingTapAt: null),
              transaction: transaction,
            );
          }
        }
      }

      return room.syncCount;
    });

    await _publishLobby(session, roomId);
    return syncCompleted;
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

  Future<LighthouseLobbySnapshot> startNewRound(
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
      if (room.state != LighthouseRoomState.live) {
        throw _error('roomNotLive', 'The room is not live.');
      }
      if (room.syncCount < _targetSyncCount) {
        throw _error(
          'roundNotComplete',
          'Complete the current round before starting another.',
        );
      }

      await LighthouseRoom.db.updateRow(
        session,
        room.copyWith(syncCount: 0),
        transaction: transaction,
      );
      final participants = await LighthouseParticipant.db.find(
        session,
        where: (t) => t.roomId.equals(roomId),
        transaction: transaction,
      );
      for (final participant in participants) {
        if (participant.pendingTapAt != null) {
          await LighthouseParticipant.db.updateRow(
            session,
            participant.copyWith(pendingTapAt: null),
            transaction: transaction,
          );
        }
      }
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
    return LighthouseLobbySnapshot(
      room: room,
      participants: participants,
      pendingTapCount: participants
          .where((participant) => participant.pendingTapAt != null)
          .length,
    );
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
      pendingTapCount: participants
          .where((participant) => participant.pendingTapAt != null)
          .length,
    );
    await session.messages.postMessage(_lobbyChannel(roomId), snapshot);
    return snapshot;
  }

  String _lobbyChannel(int roomId) => '$_lobbyChannelPrefix$roomId';

  String _newSecretToken() {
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
