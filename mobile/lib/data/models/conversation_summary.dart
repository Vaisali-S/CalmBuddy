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

  factory ConversationSummary.fromJson(Map<String, dynamic> json) => ConversationSummary(
        id: json['id'],
        title: json['title'],
        preview: json['preview'] ?? '',
        dominantEmotion: json['dominantEmotion'] ?? 'neutral',
        messageCount: json['messageCount'] ?? 0,
        updatedAt: DateTime.parse(json['updatedAt']),
      );
}