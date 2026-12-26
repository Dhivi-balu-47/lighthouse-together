import 'package:flutter/material.dart';
import '../client.dart';
import 'room_screen.dart';

class CommonlightHomeScreen extends StatefulWidget {
  const CommonlightHomeScreen({super.key});

  @override
  State<CommonlightHomeScreen> createState() => _CommonlightHomeScreenState();
}

class _CommonlightHomeScreenState extends State<CommonlightHomeScreen> {
  final _title = TextEditingController();
  final _prompt = TextEditingController();
  final _joinCode = TextEditingController();
  final _name = TextEditingController();
  int _target = 5;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _prompt.dispose();
    _joinCode.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _createRoom() async {
    if (_title.text.trim().isEmpty || _prompt.text.trim().isEmpty ||
        _name.text.trim().isEmpty) {
      setState(() => _error = 'Fill in the room title, prompt and your name.');
      return;
    }
    setState(() { _busy = true; _error = null; });
    try {
      final room = await client.commonlight.createRoom(
        _title.text.trim(), _prompt.text.trim(),
        targetContributionCount: _target,
      );
      await client.commonlight.joinRoom(room.code, _name.text.trim(), '#315C4C');
      if (!mounted) return;
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => RoomScreen(roomId: room.id!, displayName: _name.text.trim()),
      ));
    } catch (e) {
      setState(() => _error = _friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _joinRoom() async {
    if (_joinCode.text.trim().isEmpty || _name.text.trim().isEmpty) {
      setState(() => _error = 'Enter the room code and your name.');
      return;
    }
    setState(() { _busy = true; _error = null; });
    try {
      final member = await client.commonlight.joinRoom(
        _joinCode.text.trim().toUpperCase(), _name.text.trim(), '#315C4C',
      );
      final memberRoom = await client.commonlight.getRoomDetails(member.sessionRoomId);
      if (!mounted) return;
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => RoomScreen(roomId: memberRoom.id!, displayName: _name.text.trim()),
      ));
    } catch (e) {
      setState(() => _error = _friendlyError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _friendlyError(Object error) {
    final text = error.toString();
    if (text.contains('unauthenticated')) return 'Please sign in and try again.';
    if (text.contains('roomNotFound')) return 'That room code was not found.';
    if (text.contains('roomEnded')) return 'This room has already ended.';
    return text.replaceFirst('Exception: ', '');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 20),
                Row(children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: colors.primary, borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.wb_sunny_rounded, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('COMMONLIGHT', style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 2,
                    )),
                    Text('A little light, shared together', style: TextStyle(color: Colors.black54)),
                  ]),
                ]),
                const SizedBox(height: 36),
                Text('Good ideas grow together.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800, height: 1.1,
                  )),
                const SizedBox(height: 10),
                const Text(
                  'Create a shared room, invite people with a simple code, '
                  'and collect everyone’s thoughts in one place.',
                  style: TextStyle(fontSize: 16, color: Colors.black54, height: 1.45),
                ),
                const SizedBox(height: 28),
                Card(child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const _SectionHeading(icon: Icons.add_circle_outline, title: 'Start a room'),
                    const SizedBox(height: 16),
                    TextField(controller: _title, decoration: const InputDecoration(
                      labelText: 'Room title', hintText: 'e.g. Our community garden',
                    )),
                    const SizedBox(height: 12),
                    TextField(controller: _prompt, maxLines: 3, decoration: const InputDecoration(
                      labelText: 'What should everyone think about?',
                      hintText: 'What is one small change that would make our place better?',
                    )),
                    const SizedBox(height: 12),
                    TextField(controller: _name, decoration: const InputDecoration(
                      labelText: 'Your display name', hintText: 'How should others see you?',
                    )),
                    const SizedBox(height: 12),
                    Row(children: [
                      const Expanded(child: Text('Contribution goal')),
                      DropdownButton<int>(
                        value: _target,
                        items: [3, 5, 8, 10, 15, 20].map((v) =>
                          DropdownMenuItem(value: v, child: Text('$v ideas'))).toList(),
                        onChanged: (v) => setState(() => _target = v ?? 5),
                      ),
                    ]),
                    const SizedBox(height: 12),
                    SizedBox(width: double.infinity, child: FilledButton.icon(
                      onPressed: _busy ? null : _createRoom,
                      icon: const Icon(Icons.auto_awesome),
                      label: Text(_busy ? 'Please wait…' : 'Create room'),
                    )),
                  ]),
                )),
                const SizedBox(height: 16),
                Card(child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const _SectionHeading(icon: Icons.meeting_room_outlined, title: 'Join a room'),
                    const SizedBox(height: 16),
                    TextField(controller: _joinCode,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: '8-character room code', hintText: 'e.g. A7K2M9PQ',
                      )),
                    const SizedBox(height: 12),
                    // Reuse the display name field when joining.
                    SizedBox(width: double.infinity, child: OutlinedButton.icon(
                      onPressed: _busy ? null : _joinRoom,
                      icon: const Icon(Icons.login),
                      label: const Text('Join with code'),
                    )),
                  ]),
                )),
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Text(_error!, style: TextStyle(color: colors.error)),
                ],
                const SizedBox(height: 20),
                const Center(child: Text('Listen • Share • Build together',
                  style: TextStyle(color: Colors.black45, letterSpacing: .5))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: Theme.of(context).colorScheme.primary),
    const SizedBox(width: 10),
    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
  ]);
}
