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

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    final parsedDate = DateTime.tryParse(
      json['entryDate']?.toString() ?? json['createdAt']?.toString() ?? '',
    );
    return JournalEntry(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      emotion: json['emotion']?.toString() ?? 'neutral',
      entryDate: parsedDate ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toDraftJson() => {
        'id': id,
        'title': title,
        'content': content,
        'entryDate': entryDate.toIso8601String(),
      };

  factory JournalEntry.fromDraftJson(Map<dynamic, dynamic> json) {
    final parsedDate = DateTime.tryParse(json['entryDate']?.toString() ?? '');
    return JournalEntry(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      entryDate: parsedDate ?? DateTime.now(),
      isDraft: true,
    );
  }
}
