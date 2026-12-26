import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lighthouse_ai_client/lighthouse_ai_client.dart';

import '../client.dart';
import '../providers/lighthouse_lobby_provider.dart';

class LighthouseLobbyScreen extends ConsumerStatefulWidget {
  const LighthouseLobbyScreen({
    super.key,
    required this.result,
    required this.onLeave,
  });

  final LighthouseJoinResult result;
  final VoidCallback onLeave;

  @override
  ConsumerState<LighthouseLobbyScreen> createState() =>
      _LighthouseLobbyScreenState();
}

class _LighthouseLobbyScreenState extends ConsumerState<LighthouseLobbyScreen> {
  bool _busy = false;
  String? _actionError;

  Future<void> _changeRoomState(bool start) async {
    final token = widget.result.hostToken;
    final roomId = widget.result.room.id;
    final participantId = widget.result.participant.id;
    if (token == null || roomId == null || participantId == null) {
      setState(() => _actionError = 'Host controls are unavailable.');
      return;
    }

    setState(() {
      _busy = true;
      _actionError = null;
    });
    try {
      if (start) {
        await client.lighthouse.startRoom(roomId, participantId, token);
      } else {
        await client.lighthouse.endRoom(roomId, participantId, token);
      }
    } catch (error) {
      if (mounted) setState(() => _actionError = '$error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final roomId = widget.result.room.id!;
    final participantId = widget.result.participant.id!;
    final lobby = ref.watch(
      lighthouseLobbyProvider(
        LighthouseLobbyArguments(
          roomId: roomId,
          participantId: participantId,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lighthouse Together'),
        leading: IconButton(
          onPressed: widget.onLeave,
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Leave room',
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: lobby.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: Color(0xFFD7B46A)),
              ),
              error: (error, _) => _MessagePanel(
                title: 'Could not connect to the lobby',
                message: '$error',
                actionLabel: 'Back',
                onAction: widget.onLeave,
              ),
              data: (snapshot) {
                final room = snapshot.room;
                if (room == null) {
                  return _MessagePanel(
                    title: 'Room cleaned up',
                    message: 'This ended room has been removed.',
                    actionLabel: 'Done',
                    onAction: widget.onLeave,
                  );
                }

                final isHost = widget.result.participant.isHost;
                final status = room.state.name;
                final canStart =
                    isHost && room.state == LighthouseRoomState.waiting;
                final canEnd =
                    isHost &&
                    (room.state == LighthouseRoomState.waiting ||
                        room.state == LighthouseRoomState.live);

                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.wb_twilight_rounded,
                              size: 52,
                              color: Color(0xFFD7B46A),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'ROOM ${room.code}',
                              style: const TextStyle(
                                color: Color(0xFFD7B46A),
                                fontWeight: FontWeight.w900,
                                fontSize: 20,
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _RoomStateBadge(state: status),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Here together',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${snapshot.participants.length} '
                                  '${snapshot.participants.length == 1 ? 'person' : 'people'}',
                                  style: const TextStyle(
                                    color: Color(0xFFB9C7CC),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            if (snapshot.participants.isEmpty)
                              const Text('No one has joined yet.')
                            else
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: snapshot.participants
                                    .map(
                                      (participant) => Chip(
                                        avatar: Icon(
                                          participant.isHost
                                              ? Icons.star_rounded
                                              : Icons.person_rounded,
                                          color: const Color(0xFFD7B46A),
                                          size: 18,
                                        ),
                                        label: Text(
                                          participant.nickname +
                                              (participant.isHost
                                                  ? ' · host'
                                                  : ''),
                                        ),
                                        backgroundColor: const Color(
                                          0xFF17384B,
                                        ),
                                        side: BorderSide.none,
                                      ),
                                    )
                                    .toList(),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (room.state == LighthouseRoomState.waiting)
                      Text(
                        isHost
                            ? 'Your group is gathering. Start when everyone is ready.'
                            : 'You’re in. The host will start when everyone is ready.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFB9C7CC),
                          fontSize: 16,
                        ),
                      ),
                    if (room.state == LighthouseRoomState.live)
                      const Text(
                        'The room is live. Stay together for the next step.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFB9C7CC),
                          fontSize: 16,
                        ),
                      ),
                    if (room.state == LighthouseRoomState.ended)
                      const Text(
                        'The host has ended this room.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFB9C7CC),
                          fontSize: 16,
                        ),
                      ),
                    const SizedBox(height: 18),
                    if (canStart)
                      FilledButton.icon(
                        onPressed: _busy ? null : () => _changeRoomState(true),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Start room'),
                      ),
                    if (canEnd)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: OutlinedButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _changeRoomState(false),
                          icon: const Icon(Icons.stop_circle_outlined),
                          label: const Text('End room'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFFD7B46A),
                            side: const BorderSide(
                              color: Color(0xFFD7B46A),
                            ),
                            minimumSize: const Size.fromHeight(52),
                          ),
                        ),
                      ),
                    if (room.state == LighthouseRoomState.ended)
                      OutlinedButton(
                        onPressed: widget.onLeave,
                        child: const Text('Leave room'),
                      ),
                    if (_actionError != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _actionError!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Color(0xFFFFB4AB)),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _RoomStateBadge extends StatelessWidget {
  const _RoomStateBadge({required this.state});

  final String state;

  @override
  Widget build(BuildContext context) {
    final label = switch (state) {
      'waiting' => 'WAITING',
      'live' => 'LIVE',
      _ => 'ENDED',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF17384B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD7B46A)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFD7B46A),
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

class _MessagePanel extends StatelessWidget {
  const _MessagePanel({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFFF7F1DF),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFB9C7CC)),
          ),
          const SizedBox(height: 20),
          OutlinedButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    ),
  );
}
