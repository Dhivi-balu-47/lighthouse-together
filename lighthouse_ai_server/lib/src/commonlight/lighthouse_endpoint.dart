import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class LighthouseEndpoint extends Endpoint {
  static const _joinCodeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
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
      var room = await LighthouseRoom.db.insertRow(
        session,
        LighthouseRoom(
          code: code,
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

      return LighthouseJoinResult(room: room, participant: host);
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

    return LighthouseJoinResult(room: room, participant: participant);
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
