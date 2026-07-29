class JournalEntry {
  final String id;
  final String title;
  final String content;
  final String emotion;
  final DateTime entryDate;
  final bool isDraft; // local-only, unsynced

  JournalEntry({
    required this.id,
    this.title = '',
    required this.content,
    this.emotion = 'neutral',
    required this.entryDate,
    this.isDraft = false,
  });

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
        id: json['_id'],
        title: json['title'] ?? '',
        content: json['content'],
        emotion: json['emotion'] ?? 'neutral',
        entryDate: DateTime.parse(json['entryDate']),
      );

  Map<String, dynamic> toDraftJson() => {
        'id': id,
        'title': title,
        'content': content,
        'entryDate': entryDate.toIso8601String(),
      };

  factory JournalEntry.fromDraftJson(Map<dynamic, dynamic> json) => JournalEntry(
        id: json['id'],
        title: json['title'] ?? '',
        content: json['content'],
        entryDate: DateTime.parse(json['entryDate']),
        isDraft: true,
      );
}