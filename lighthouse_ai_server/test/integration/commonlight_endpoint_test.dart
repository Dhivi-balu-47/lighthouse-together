import 'package:lighthouse_ai_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart' show Scope;
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Commonlight rooms', (sessionBuilder, endpoints) {
    final host = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440000',
        {Scope('user')},
      ),
    );
    final member = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440001',
        {Scope('user')},
      ),
    );
    final stranger = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440002',
        {Scope('user')},
      ),
    );
    final unauthenticated = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.unauthenticated(),
    );

    test(
      'when a member joins and contributes then room details include it',
      () async {
        final room = await endpoints.commonlight.createRoom(
          host,
          'Gathering',
          'What makes a place welcoming?',
          targetContributionCount: 5,
        );
        final joinedMember = await endpoints.commonlight.joinRoom(
          member,
          room.code.toLowerCase(),
          'Ari',
          '#12ABEF',
        );

        final contribution = await endpoints.commonlight.submitContribution(
          member,
          room.id!,
          'A warm welcome.',
          'spark',
        );
        final details = await endpoints.commonlight.getRoomDetails(
          member,
          room.id!,
        );

        expect(joinedMember.displayName, 'Ari');
        expect(contribution.body, 'A warm welcome.');
        expect(details.members, hasLength(1));
        expect(details.contributions, hasLength(1));

        final endedRoom = await endpoints.commonlight.endRoom(host, room.id!);
        expect(endedRoom.isActive, isFalse);
      },
    );

    test('when a non-member accesses a room then access is denied', () async {
      final room = await endpoints.commonlight.createRoom(
        host,
        'Gathering',
        'What makes a place welcoming?',
        targetContributionCount: 5,
      );

      await expectLater(
        endpoints.commonlight.getRoomDetails(stranger, room.id!),
        throwsA(
          isA<CommonlightException>().having(
            (error) => error.code,
            'code',
            'notAMember',
          ),
        ),
      );
      await expectLater(
        endpoints.commonlight.endRoom(stranger, room.id!),
        throwsA(
          isA<CommonlightException>().having(
            (error) => error.code,
            'code',
            'notRoomHost',
          ),
        ),
      );
    });

    test(
      'when an unauthenticated user creates a room then it is rejected',
      () async {
        await expectLater(
          endpoints.commonlight.createRoom(
            unauthenticated,
            'Gathering',
            'What makes a place welcoming?',
            targetContributionCount: 5,
          ),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );
  });
}
