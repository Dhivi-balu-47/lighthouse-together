import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class LighthouseRoomCleanupFutureCall extends FutureCall {
  Future<void> deleteEndedRoom(Session session, int roomId) async {
    final room = await LighthouseRoom.db.findById(session, roomId);
    if (room == null || room.state != LighthouseRoomState.ended) {
      return;
    }

    await LighthouseRoom.db.deleteRow(session, room);
    await session.messages.postMessage(
      'lighthouse-lobby-$roomId',
      LighthouseLobbySnapshot(room: null, participants: []),
    );
  }
}
