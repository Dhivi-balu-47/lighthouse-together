import 'package:lighthouse_ai_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given anonymous Lighthouse rooms', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when a room is created then it returns a waiting room and host',
      () async {
        final result = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          '  Ari  ',
        );

        expect(result.room.code, matches(RegExp(r'^[A-Z2-9]{8}$')));
        expect(result.room.state, LighthouseRoomState.waiting);
        expect(result.room.hostParticipantId, result.participant.id);
        expect(result.participant.nickname, 'Ari');
        expect(result.participant.isHost, isTrue);
      },
    );

    test(
      'when a player joins by lowercase code then nickname is normalized',
      () async {
        final host = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          'Harper',
        );

        final player = await endpoints.lighthouse.joinRoom(
          sessionBuilder,
          host.room.code.toLowerCase(),
          '  Sam  ',
        );

        expect(player.room.id, host.room.id);
        expect(player.participant.roomId, host.room.id);
        expect(player.participant.nickname, 'Sam');
        expect(player.participant.isHost, isFalse);
      },
    );

    test('when nickname or room code is invalid then it is rejected', () async {
      await expectLater(
        endpoints.lighthouse.createRoom(sessionBuilder, '   '),
        throwsA(
          isA<LighthouseException>().having(
            (error) => error.code,
            'code',
            'invalidNickname',
          ),
        ),
      );
      await expectLater(
        endpoints.lighthouse.joinRoom(sessionBuilder, 'bad', 'Sam'),
        throwsA(
          isA<LighthouseException>().having(
            (error) => error.code,
            'code',
            'invalidRoomCode',
          ),
        ),
      );
    });

    test(
      'when a valid code does not identify a room then join is rejected',
      () async {
        await expectLater(
          endpoints.lighthouse.joinRoom(
            sessionBuilder,
            'ABCDEFGH',
            'Sam',
          ),
          throwsA(
            isA<LighthouseException>().having(
              (error) => error.code,
              'code',
              'roomNotFound',
            ),
          ),
        );
      },
    );
  });
}
