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

    test(
      'when a late joiner watches then current room and participant state arrives',
      () async {
        final host = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          'Harper',
        );
        final player = await endpoints.lighthouse.joinRoom(
          sessionBuilder,
          host.room.code,
          'Sam',
        );

        final snapshot = await endpoints.lighthouse
            .watchLobby(
              sessionBuilder,
              host.room.id!,
              player.participant.id!,
            )
            .first;

        expect(snapshot.room?.state, LighthouseRoomState.waiting);
        expect(
          snapshot.participants.map((participant) => participant.nickname),
          ['Harper', 'Sam'],
        );
      },
    );

    test(
      'when the host starts then all lobby stream subscribers receive live state',
      () async {
        final host = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          'Harper',
        );
        final player = await endpoints.lighthouse.joinRoom(
          sessionBuilder,
          host.room.code,
          'Sam',
        );
        final stream = endpoints.lighthouse.watchLobby(
          sessionBuilder,
          host.room.id!,
          player.participant.id!,
        );
        final expectation = expectLater(
          stream.take(2),
          emitsInOrder([
            isA<LighthouseLobbySnapshot>().having(
              (snapshot) => snapshot.room?.state,
              'initial state',
              LighthouseRoomState.waiting,
            ),
            isA<LighthouseLobbySnapshot>().having(
              (snapshot) => snapshot.room?.state,
              'updated state',
              LighthouseRoomState.live,
            ),
          ]),
        );
        await flushEventQueue();

        await endpoints.lighthouse.startRoom(
          sessionBuilder,
          host.room.id!,
          host.participant.id!,
          host.hostToken!,
        );
        await expectation;
      },
    );

    test(
      'when a player tries host controls then server rejects the request',
      () async {
        final host = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          'Harper',
        );
        final player = await endpoints.lighthouse.joinRoom(
          sessionBuilder,
          host.room.code,
          'Sam',
        );

        await expectLater(
          endpoints.lighthouse.startRoom(
            sessionBuilder,
            host.room.id!,
            player.participant.id!,
            host.hostToken!,
          ),
          throwsA(
            isA<LighthouseException>().having(
              (error) => error.code,
              'code',
              'notRoomHost',
            ),
          ),
        );
      },
    );

    test(
      'when the host ends the room then the ended state is broadcast',
      () async {
        final host = await endpoints.lighthouse.createRoom(
          sessionBuilder,
          'Harper',
        );
        final player = await endpoints.lighthouse.joinRoom(
          sessionBuilder,
          host.room.code,
          'Sam',
        );
        final stream = endpoints.lighthouse.watchLobby(
          sessionBuilder,
          host.room.id!,
          player.participant.id!,
        );
        final expectation = expectLater(
          stream.take(2),
          emitsInOrder([
            isA<LighthouseLobbySnapshot>().having(
              (snapshot) => snapshot.room?.state,
              'initial state',
              LighthouseRoomState.waiting,
            ),
            isA<LighthouseLobbySnapshot>().having(
              (snapshot) => snapshot.room?.state,
              'ended state',
              LighthouseRoomState.ended,
            ),
          ]),
        );
        await flushEventQueue();

        await endpoints.lighthouse.endRoom(
          sessionBuilder,
          host.room.id!,
          host.participant.id!,
          host.hostToken!,
        );
        await expectation;
        await expectLater(
          endpoints.lighthouse.joinRoom(
            sessionBuilder,
            host.room.code,
            'Late arrival',
          ),
          throwsA(
            isA<LighthouseException>().having(
              (error) => error.code,
              'code',
              'roomEnded',
            ),
          ),
        );
      },
    );
  }, rollbackDatabase: RollbackDatabase.disabled);
}
