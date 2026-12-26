import 'dart:math' as math;
import 'dart:ui' as ui;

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
  bool _tapBusy = false;
  String? _actionError;
  String? _tapMessage;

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

  Future<void> _startNewRound() async {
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
      _tapMessage = null;
    });
    try {
      await client.lighthouse.startNewRound(roomId, participantId, token);
    } catch (error) {
      if (mounted) setState(() => _actionError = '$error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _tapLighthouse() async {
    final roomId = widget.result.room.id;
    final participantId = widget.result.participant.id;
    if (roomId == null || participantId == null) {
      setState(() => _actionError = 'Room controls are unavailable.');
      return;
    }

    setState(() {
      _tapBusy = true;
      _actionError = null;
      _tapMessage = null;
    });
    try {
      final syncCompleted = await client.lighthouse.tapLighthouse(
        roomId,
        participantId,
        widget.result.participantToken,
      );
      final roundComplete =
          ref
              .read(
                lighthouseLobbyProvider(
                  LighthouseLobbyArguments(
                    roomId: roomId,
                    participantId: participantId,
                  ),
                ),
              )
              .valueOrNull
              ?.room
              ?.syncCount ==
          5;
      if (mounted) {
        setState(() {
          _tapMessage = roundComplete
              ? null
              : syncCompleted
              ? 'Perfect sync! The group meter is glowing brighter.'
              : 'Tap received. Waiting for the rest of the group.';
        });
      }
    } catch (error) {
      if (mounted) setState(() => _actionError = '$error');
    } finally {
      if (mounted) setState(() => _tapBusy = false);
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
    ref.listen(
      lighthouseLobbyProvider(
        LighthouseLobbyArguments(
          roomId: roomId,
          participantId: participantId,
        ),
      ),
      (previous, next) {
        if (next.valueOrNull?.room?.syncCount == 5 && _tapMessage != null) {
          setState(() => _tapMessage = null);
        }
      },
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

                if (room.state == LighthouseRoomState.live &&
                    room.syncCount >= 5) {
                  return _RoundResultView(
                    isHost: isHost,
                    busy: _busy,
                    error: _actionError,
                    onStartNewRound: _startNewRound,
                    onEndRoom: () => _changeRoomState(false),
                  );
                }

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
                      _TapRoundCard(
                        syncCount: room.syncCount,
                        pendingTapCount: snapshot.pendingTapCount,
                        playerCount: snapshot.participants.length,
                        busy: _tapBusy,
                        message: _tapMessage,
                        onTap: _tapBusy || room.syncCount >= 5
                            ? null
                            : _tapLighthouse,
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

class _RoundResultView extends StatefulWidget {
  const _RoundResultView({
    required this.isHost,
    required this.busy,
    required this.error,
    required this.onStartNewRound,
    required this.onEndRoom,
  });

  final bool isHost;
  final bool busy;
  final String? error;
  final VoidCallback onStartNewRound;
  final VoidCallback onEndRoom;

  @override
  State<_RoundResultView> createState() => _RoundResultViewState();
}

class _RoundResultViewState extends State<_RoundResultView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 300,
                height: 230,
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) => CustomPaint(
                    painter: _LighthouseWavePainter(_animation.value),
                    child: child,
                  ),
                  child: const Align(
                    alignment: Alignment(0, 0.46),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.wb_twilight_rounded,
                          size: 70,
                          color: Color(0xFFD7B46A),
                        ),
                        Icon(
                          Icons.water_rounded,
                          size: 34,
                          color: Color(0xFF79A7A8),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'THE LIGHT IS ALIVE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFD7B46A),
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Five perfect syncs.\nOne shared light.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFFF7F1DF),
                  fontWeight: FontWeight.w900,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'You brought the group light to life.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFB9C7CC), fontSize: 16),
              ),
              const SizedBox(height: 24),
              if (widget.isHost) ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: widget.busy ? null : widget.onStartNewRound,
                    icon: const Icon(Icons.replay_rounded),
                    label: Text(
                      widget.busy ? 'Starting…' : 'Start a new round',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: widget.busy ? null : widget.onEndRoom,
                    icon: const Icon(Icons.stop_circle_outlined),
                    label: const Text('End room'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFD7B46A),
                      side: const BorderSide(color: Color(0xFFD7B46A)),
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                ),
              ] else
                const Text(
                  'The host can start another round or end the room.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFB9C7CC)),
                ),
              if (widget.error != null) ...[
                const SizedBox(height: 12),
                Text(
                  widget.error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFFFB4AB)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LighthouseWavePainter extends CustomPainter {
  const _LighthouseWavePainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.57);
    final sweep = (progress - 0.5) * 1.25;
    final beamLength = size.height * 0.74;
    final leftAngle = -math.pi / 2 + sweep - 0.16;
    final rightAngle = -math.pi / 2 + sweep + 0.16;
    final beam = Path()
      ..moveTo(origin.dx, origin.dy)
      ..lineTo(
        origin.dx + math.cos(leftAngle) * beamLength,
        origin.dy + math.sin(leftAngle) * beamLength,
      )
      ..lineTo(
        origin.dx + math.cos(rightAngle) * beamLength,
        origin.dy + math.sin(rightAngle) * beamLength,
      )
      ..close();
    final middle = Offset(
      origin.dx + math.cos(-math.pi / 2 + sweep) * beamLength,
      origin.dy + math.sin(-math.pi / 2 + sweep) * beamLength,
    );
    canvas.drawPath(
      beam,
      Paint()
        ..shader = ui.Gradient.linear(
          origin,
          middle,
          const [Color(0x55D7B46A), Color(0x00D7B46A)],
        ),
    );

    final waveAlpha = 0.08 + math.sin(progress * math.pi) * 0.14;
    final wavePaint = Paint()
      ..color = Color.fromRGBO(121, 167, 168, waveAlpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (var index = 0; index < 3; index++) {
      final width = 72.0 + index * 28;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height * 0.88),
          width: width,
          height: 12 + index * 3,
        ),
        wavePaint,
      );
    }
  }

  @override
  bool shouldRepaint(_LighthouseWavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _TapRoundCard extends StatelessWidget {
  const _TapRoundCard({
    required this.syncCount,
    required this.pendingTapCount,
    required this.playerCount,
    required this.busy,
    required this.message,
    required this.onTap,
  });

  final int syncCount;
  final int pendingTapCount;
  final int playerCount;
  final bool busy;
  final String? message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isComplete = syncCount >= 5;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            Text(
              isComplete ? 'ROUND COMPLETE' : 'SYNC UP',
              style: const TextStyle(
                color: Color(0xFFD7B46A),
                fontSize: 13,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isComplete
                  ? 'You brought the group light to life.'
                  : '$syncCount of 5 group syncs',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFFF7F1DF),
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: List.generate(
                5,
                (index) => Expanded(
                  child: Container(
                    height: 12,
                    margin: EdgeInsets.only(right: index == 4 ? 0 : 7),
                    decoration: BoxDecoration(
                      color: index < syncCount
                          ? const Color(0xFFD7B46A)
                          : const Color(0xFF315466),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              '$pendingTapCount of $playerCount players tapped',
              style: const TextStyle(color: Color(0xFFB9C7CC)),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 176,
              height: 176,
              child: FilledButton(
                onPressed: onTap,
                style: FilledButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(18),
                  backgroundColor: isComplete
                      ? const Color(0xFF79A7A8)
                      : const Color(0xFFD7B46A),
                ),
                child: busy
                    ? const CircularProgressIndicator(
                        color: Color(0xFF071A2B),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isComplete
                                ? Icons.check_rounded
                                : Icons.wb_twilight_rounded,
                            size: 66,
                            color: const Color(0xFF071A2B),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isComplete ? 'COMPLETE' : 'TAP TO SYNC',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xFF071A2B),
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: 12),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFB9C7CC)),
              ),
            ],
          ],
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
