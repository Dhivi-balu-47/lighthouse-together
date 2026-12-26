import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lighthouse_ai_client/lighthouse_ai_client.dart';

import '../client.dart';

final lighthouseJoinProvider =
    AsyncNotifierProvider<LighthouseJoinController, LighthouseJoinResult?>(
      LighthouseJoinController.new,
    );

class LighthouseJoinController extends AsyncNotifier<LighthouseJoinResult?> {
  @override
  LighthouseJoinResult? build() => null;

  Future<void> createRoom(String nickname) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => client.lighthouse.createRoom(nickname),
    );
  }

  Future<void> joinRoom(String code, String nickname) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => client.lighthouse.joinRoom(code, nickname),
    );
  }

  void reset() => state = const AsyncData(null);
}
