class ComfortMessage {
  final String id;
  final String message;
  final String persona;

  ComfortMessage({required this.id, required this.message, required this.persona});

  factory ComfortMessage.fromJson(Map<String, dynamic> json) => ComfortMessage(
        id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
        message: json['message']?.toString() ?? '',
        persona: json['persona']?.toString() ?? 'Self',
      );
}
