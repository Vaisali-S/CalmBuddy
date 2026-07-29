class ChatMessage {
  final String role;
  final String content;
  final String? emotion;
  final DateTime timestamp;

  ChatMessage({required this.role, required this.content, this.emotion, DateTime? timestamp})
      : timestamp = timestamp ?? DateTime.now();

  bool get isUser => role == 'user';
}