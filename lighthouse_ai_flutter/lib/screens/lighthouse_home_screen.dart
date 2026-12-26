import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/lighthouse_join_provider.dart';
import 'lighthouse_lobby_screen.dart';

class LighthouseHomeScreen extends ConsumerStatefulWidget {
  const LighthouseHomeScreen({super.key});

  @override
  ConsumerState<LighthouseHomeScreen> createState() =>
      _LighthouseHomeScreenState();
}

class _LighthouseHomeScreenState extends ConsumerState<LighthouseHomeScreen> {
  final _nickname = TextEditingController();
  final _roomCode = TextEditingController();
  bool _createMode = true;

  @override
  void dispose() {
    _nickname.dispose();
    _roomCode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final nickname = _nickname.text.trim();
    final controller = ref.read(lighthouseJoinProvider.notifier);
    if (_createMode) {
      await controller.createRoom(nickname);
    } else {
      await controller.joinRoom(_roomCode.text, nickname);
    }
  }

  @override
  Widget build(BuildContext context) {
    final joinState = ref.watch(lighthouseJoinProvider);
    final joinResult = joinState.valueOrNull;
    if (joinResult != null) {
      return LighthouseLobbyScreen(
        result: joinResult,
        onLeave: () => ref.read(lighthouseJoinProvider.notifier).reset(),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 28),
                const _LighthouseMark(),
                const SizedBox(height: 22),
                Text(
                  'Lighthouse Together',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFFF7F1DF),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'One place. One light.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFB9C7CC),
                    fontSize: 16,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 32),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SegmentedButton<bool>(
                          segments: const [
                            ButtonSegment(
                              value: true,
                              label: Text('Create'),
                              icon: Icon(Icons.add_rounded),
                            ),
                            ButtonSegment(
                              value: false,
                              label: Text('Join'),
                              icon: Icon(Icons.meeting_room_outlined),
                            ),
                          ],
                          selected: {_createMode},
                          onSelectionChanged: (value) {
                            setState(() => _createMode = value.first);
                          },
                        ),
                        const SizedBox(height: 18),
                        TextField(
                          controller: _nickname,
                          maxLength: 24,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Nickname',
                            hintText: 'How should we call you?',
                            counterText: '',
                          ),
                        ),
                        if (!_createMode) ...[
                          const SizedBox(height: 14),
                          TextField(
                            controller: _roomCode,
                            maxLength: 8,
                            textCapitalization: TextCapitalization.characters,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                            decoration: const InputDecoration(
                              labelText: 'Room code',
                              hintText: 'ABCDEFGH',
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        FilledButton(
                          onPressed: joinState.isLoading ? null : _submit,
                          child: joinState.isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFF071A2B),
                                  ),
                                )
                              : Text(
                                  _createMode ? 'Create a room' : 'Join room',
                                ),
                        ),
                        if (joinState.hasError) ...[
                          const SizedBox(height: 14),
                          Text(
                            _friendlyError(joinState.error!),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFFFFB4AB),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _friendlyError(Object error) {
    final text = error.toString();
    if (text.contains('invalidNickname')) {
      return 'Nickname must be 1 to 24 valid characters.';
    }
    if (text.contains('invalidRoomCode')) {
      return 'Enter an 8-character room code.';
    }
    if (text.contains('roomNotFound')) {
      return 'No room matches that code.';
    }
    if (text.contains('roomEnded')) {
      return 'That room has ended.';
    }
    return text.replaceFirst('Exception: ', '');
  }
}

class _LighthouseMark extends StatelessWidget {
  const _LighthouseMark();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 88,
        height: 88,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF102A3D),
        ),
        child: const Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.light_mode_rounded,
              size: 52,
              color: Color(0xFFD7B46A),
            ),
            Positioned(
              bottom: 18,
              child: Icon(
                Icons.water_rounded,
                size: 28,
                color: Color(0xFF79A7A8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
