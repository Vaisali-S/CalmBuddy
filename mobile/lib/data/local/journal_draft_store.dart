import 'package:hive_flutter/hive_flutter.dart';
import '../models/journal_entry.dart';

class JournalDraftStore {
  static const _boxName = 'journal_drafts';

  Future<Box> get _box async =>
      Hive.isBoxOpen(_boxName) ? Hive.box(_boxName) : await Hive.openBox(_boxName);

  Future<void> saveDraft(JournalEntry entry) async {
    final box = await _box;
    await box.put(entry.id, entry.toDraftJson());
  }

  Future<void> deleteDraft(String id) async {
    final box = await _box;
    await box.delete(id);
  }

  Future<List<JournalEntry>> getDrafts() async {
    final box = await _box;
    return box.values.map((v) => JournalEntry.fromDraftJson(Map<dynamic, dynamic>.from(v))).toList();
  }
}