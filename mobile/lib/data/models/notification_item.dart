class NotificationItem {
  final String id;
  final String message;
  final String persona;
  final bool read;
  final DateTime createdAt;

  NotificationItem({required this.id, required this.message, required this.persona, required this.read, required this.createdAt});

  factory NotificationItem.fromJson(Map<String, dynamic> json) => NotificationItem(
        id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
        message: json['message']?.toString() ?? '',
        persona: json['persona']?.toString() ?? 'Self',
        read: json['read'] == true,
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      );
}
