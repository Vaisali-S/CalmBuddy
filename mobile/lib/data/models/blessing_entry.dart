class BlessingEntry {
  final String id;
  final String content;
  final DateTime createdAt;
  BlessingEntry({required this.id, required this.content, required this.createdAt});

  factory BlessingEntry.fromJson(Map<String, dynamic> json) =>
      BlessingEntry(id: json['_id'], content: json['content'], createdAt: DateTime.parse(json['createdAt']));
}

class BlessingsData {
  final List<BlessingEntry> entries;
  final int count;
  final int? nextMilestone;
  final List<int> milestones;

  BlessingsData({required this.entries, required this.count, this.nextMilestone, required this.milestones});

  factory BlessingsData.fromJson(Map<String, dynamic> json) => BlessingsData(
        entries: (json['entries'] as List<dynamic>).map((e) => BlessingEntry.fromJson(e)).toList(),
        count: json['count'],
        nextMilestone: json['nextMilestone'],
        milestones: List<int>.from(json['milestones'] ?? []),
      );
}