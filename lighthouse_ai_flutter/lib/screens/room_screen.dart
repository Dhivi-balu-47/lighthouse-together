import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lighthouse_ai_client/lighthouse_ai_client.dart';
import '../client.dart';

class RoomScreen extends StatefulWidget {
  const RoomScreen({super.key, required this.roomId, required this.displayName});
  final int roomId;
  final String displayName;

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  final _contribution = TextEditingController();
  String _symbol = '💡';
  SessionRoom? _room;
  bool _busy = false;
  String? _error;

  static const _symbols = ['💡', '🌱', '❤️', '🤝', '✨', '🌍', '🎨', '🚀'];

  @override
  void initState() { super.initState(); _loadRoom(); }
  @override
  void dispose() { _contribution.dispose(); super.dispose(); }

  Future<void> _loadRoom() async {
    try {
      final room = await client.commonlight.getRoomDetails(widget.roomId);
      if (mounted) setState(() { _room = room; _error = null; });
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    }
  }

  Future<void> _submit() async {
    final text = _contribution.text.trim();
    if (text.isEmpty) return;
    setState(() { _busy = true; _error = null; });
    try {
      await client.commonlight.submitContribution(widget.roomId, text, _symbol);
      _contribution.clear();
      await _loadRoom();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _endRoom() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End this room?'),
        content: const Text('Everyone will be able to see the ideas, but no new contributions can be added.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep open')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('End room')),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await client.commonlight.endRoom(widget.roomId);
      await _loadRoom();
    } catch (e) {
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final room = _room;
    final contributions = room?.contributions ?? [];
    final members = room?.members ?? [];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commonlight'),
        actions: [
          IconButton(tooltip: 'Refresh', onPressed: _loadRoom, icon: const Icon(Icons.refresh)),
          if (room != null && room.isActive)
            IconButton(tooltip: 'End room', onPressed: _endRoom, icon: const Icon(Icons.stop_circle_outlined)),
        ],
      ),
      body: room == null
        ? Center(child: _error == null ? const CircularProgressIndicator() : Padding(
            padding: const EdgeInsets.all(24), child: Text(_error!)))
        : ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0E9),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Expanded(child: Text('SHARED ROOM', style: TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.6,
                    ))),
                    _StatusPill(active: room.isActive),
                  ]),
                  const SizedBox(height: 12),
                  Text(room.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  )),
                  const SizedBox(height: 8),
                  Text(room.prompt, style: const TextStyle(fontSize: 16, height: 1.4)),
                  const SizedBox(height: 18),
                  Row(children: [
                    const Text('ROOM CODE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const SizedBox(width: 10),
                    SelectableText(room.code, style: const TextStyle(
                      fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: 2,
                    )),
                    IconButton(
                      tooltip: 'Copy room code',
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: room.code));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Room code copied.')),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 18),
                    ),
                  ]),
                ]),
              ),
              const SizedBox(height: 18),
              Row(children: [
                Expanded(child: _StatCard(label: 'Ideas shared', value: '${contributions.length}', icon: Icons.lightbulb_outline)),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(label: 'People here', value: '${members.length}', icon: Icons.people_outline)),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(label: 'Goal', value: '${room.targetContributionCount}', icon: Icons.flag_outlined)),
              ]),
              const SizedBox(height: 22),
              Text('Add your thought', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              if (room.isActive) ...[
                Wrap(spacing: 8, children: _symbols.map((s) => ChoiceChip(
                  label: Text(s, style: const TextStyle(fontSize: 19)),
                  selected: _symbol == s,
                  onSelected: (_) => setState(() => _symbol = s),
                )).toList()),
                const SizedBox(height: 10),
                TextField(controller: _contribution, maxLength: 280, maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Share one idea, thought or small action…',
                    alignLabelWithHint: true,
                  )),
                SizedBox(width: double.infinity, child: FilledButton.icon(
                  onPressed: _busy ? null : _submit,
                  icon: const Icon(Icons.send_rounded),
                  label: Text(_busy ? 'Sharing…' : 'Share contribution'),
                )),
              ] else
                const Text('This room has ended. Contributions are now closed.'),
              if (_error != null) Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
              const SizedBox(height: 24),
              Text('The shared wall', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              if (contributions.isEmpty)
                const Card(child: Padding(
                  padding: EdgeInsets.all(22),
                  child: Text('No thoughts yet. Be the first to add a little light.'),
                ))
              else
                ...contributions.reversed.map((item) {
                  final matchingMembers = members.where((m) => m.id == item.roomMemberId).toList();
                  final member = matchingMembers.isEmpty ? null : matchingMembers.first;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFE8F0E9),
                        child: Text(item.symbol, style: const TextStyle(fontSize: 20)),
                      ),
                      title: Text(item.body),
                      subtitle: Text(member?.displayName ?? 'Community member'),
                    ),
                  );
                }),
              const SizedBox(height: 20),
              Text('People in this room', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: members.map((m) =>
                Chip(avatar: const Icon(Icons.person_outline, size: 18), label: Text(m.displayName))
              ).toList()),
            ],
          ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.active});
  final bool active;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: active ? const Color(0xFFD3E8D8) : const Color(0xFFE5E5E5),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(active ? 'LIVE' : 'ENDED', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
  );
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon});
  final String label, value;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
    child: Column(children: [
      Icon(icon, size: 19, color: Theme.of(context).colorScheme.primary),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 19)),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.black54)),
    ]),
  ));
}
