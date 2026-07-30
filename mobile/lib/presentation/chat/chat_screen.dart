import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/theme.dart';
import '../../core/widgets/glow_orb.dart';
import 'chat_controller.dart';
import 'widgets/comfort_card.dart';

const _prompts = [
  'Tell me a story', 'Give me some motivation', 'Make me happy',
  'Recollect my happy memory', 'Suggest me a song', 'Tell me a joke',
];

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});
  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  void _send([String? preset]) {
    final text = preset ?? _inputCtrl.text;
    if (text.trim().isEmpty) return;
    ref.read(chatControllerProvider.notifier).send(text);
    _inputCtrl.clear();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  @override
  void dispose() {
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatControllerProvider);
    final c = Theme.of(context).calmColors;

    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [
          GlowOrb(size: 32),
          SizedBox(width: 10),
          Text('Hi, Adeline!'),
        ]),
      ),
      body: Column(
        children: [
          if (state.pendingComfort != null)
            ComfortCard(
              message: state.pendingComfort!.message,
              persona: state.pendingComfort!.persona,
              onDismiss: () => ref.read(chatControllerProvider.notifier).dismissComfort(),
            ),
          if (state.messages.isEmpty) ...[
            const SizedBox(height: 12),
            Text("What's in your mind lately?", style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8, runSpacing: 8,
                children: _prompts.map((p) => ActionChip(
                  label: Text(p),
                  onPressed: () => _send(p),
                )).toList(),
              ),
            ),
          ],
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(16),
              itemCount: state.messages.length,
              itemBuilder: (context, i) {
                final m = state.messages[i];
                return Align(
                  alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      gradient: m.isUser ? AppGradients.accent(c) : null,
                      color: m.isUser ? null : c.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(m.isUser ? 18 : 4),
                        bottomRight: Radius.circular(m.isUser ? 4 : 18),
                      ),
                    ),
                    child: Text(m.content, style: TextStyle(color: m.isUser ? Colors.white : c.textPrimary)),
                  ),
                );
              },
            ),
          ),
          if (state.sending)
            const Padding(padding: EdgeInsets.only(bottom: 8), child: LinearProgressIndicator(minHeight: 2)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      decoration: const InputDecoration(hintText: 'Write a message', border: OutlineInputBorder()),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(onPressed: () => _send(), icon: const Icon(Icons.send)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
