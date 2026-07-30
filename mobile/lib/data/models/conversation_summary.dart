class ConversationSummary {
  final String id;
  final String title;
  final String preview;
  final String dominantEmotion;
  final int messageCount;
  final DateTime updatedAt;

  ConversationSummary({
    required this.id, required this.title, required this.preview,
    required this.dominantEmotion, required this.messageCount, required this.updatedAt,
  });

  factory ConversationSummary.fromJson(Map<String, dynamic> json) {
    final updated = DateTime.tryParse(json['updatedAt']?.toString() ?? '');
    return ConversationSummary(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      title: json['title']?.toString().isNotEmpty == true ? json['title'].toString() : 'Conversation',
      preview: json['preview']?.toString() ?? '',
      dominantEmotion: json['dominantEmotion']?.toString() ?? 'neutral',
      messageCount: (json['messageCount'] as num?)?.toInt() ?? 0,
      updatedAt: updated ?? DateTime.now(),
    );
  }
}
