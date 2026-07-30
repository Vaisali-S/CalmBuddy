import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../config/providers.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/models/journal_entry.dart';

class JournalEditorScreen extends ConsumerStatefulWidget {
  const JournalEditorScreen({super.key});
  @override
  ConsumerState<JournalEditorScreen> createState() => _JournalEditorScreenState();
}

class _JournalEditorScreenState extends ConsumerState<JournalEditorScreen> {
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();
  late final String _draftId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _draftId = const Uuid().v4();
    _contentCtrl.addListener(_autosave);
    _titleCtrl.addListener(_autosave);
  }

  void _autosave() {
    if (_contentCtrl.text.trim().isEmpty) return;
    ref.read(journalDraftStoreProvider).saveDraft(JournalEntry(
          id: _draftId,
          title: _titleCtrl.text,
          content: _contentCtrl.text,
          entryDate: DateTime.now(),
        ));
  }

  Future<void> _submit() async {
    if (_contentCtrl.text.trim().isEmpty) return;
    setState(() => _saving = true);
    try {
      await ref.read(journalRepositoryProvider).createEntry(
            title: _titleCtrl.text.trim(),
            content: _contentCtrl.text.trim(),
          );
      await ref.read(journalDraftStoreProvider).deleteDraft(_draftId);
      ref.invalidate(journalEntriesProvider);
      if (mounted) context.pop();
    } on Exception catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _contentCtrl.removeListener(_autosave);
    _titleCtrl.removeListener(_autosave);
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Entry'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(child: _saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : TextButton(onPressed: _submit, child: const Text('Save'))),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(hintText: 'Title (optional)', border: InputBorder.none),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Divider(),
            const SizedBox(height: 8),
            Expanded(
              child: TextField(
                controller: _contentCtrl,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(hintText: "What's on your mind today?", border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 12),
            GradientButton(label: 'Save Entry', onPressed: _submit, loading: _saving),
          ],
        ),
      ),
    );
  }
}
