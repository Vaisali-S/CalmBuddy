class BlessingEntry {
  final String id;
  final String content;
  final DateTime createdAt;
  BlessingEntry({required this.id, required this.content, required this.createdAt});

  factory BlessingEntry.fromJson(Map<String, dynamic> json) => BlessingEntry(
        id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
        content: json['content']?.toString() ?? '',
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      );
}

class BlessingsData {
  final List<BlessingEntry> entries;
  final int count;
  final int? nextMilestone;
  final List<int> milestones;

  BlessingsData({required this.entries, required this.count, this.nextMilestone, required this.milestones});

  factory BlessingsData.fromJson(Map<String, dynamic> json) => BlessingsData(
        entries: (json['entries'] as List<dynamic>? ?? [])
            .whereType<Map<String, dynamic>>()
            .map(BlessingEntry.fromJson)
            .toList(),
        count: (json['count'] as num?)?.toInt() ?? 0,
        nextMilestone: (json['nextMilestone'] as num?)?.toInt(),
        milestones: (json['milestones'] as List<dynamic>? ?? [])
            .whereType<num>()
            .map((item) => item.toInt())
            .toList(),
      );
}
