import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lighthouse_ai_client/lighthouse_ai_client.dart';

import '../client.dart';

final lighthouseLobbyProvider = StreamProvider.autoDispose
    .family<LighthouseLobbySnapshot, LighthouseLobbyArguments>(
      (ref, arguments) => client.lighthouse.watchLobby(
        arguments.roomId,
        arguments.participantId,
      ),
    );

class LighthouseLobbyArguments {
  const LighthouseLobbyArguments({
    required this.roomId,
    required this.participantId,
  });

  final int roomId;
  final int participantId;

  @override
  bool operator ==(Object other) =>
      other is LighthouseLobbyArguments &&
      other.roomId == roomId &&
      other.participantId == participantId;

  @override
  int get hashCode => Object.hash(roomId, participantId);
}
