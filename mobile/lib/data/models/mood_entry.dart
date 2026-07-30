class MoodEntry {
  final DateTime date;
  final double avgScore; // -2..+2
  final String dominantEmotion;
  final int count;

  MoodEntry({required this.date, required this.avgScore, required this.dominantEmotion, required this.count});

  factory MoodEntry.fromJson(Map<String, dynamic> json) => MoodEntry(
        date: DateTime.tryParse(json['date']?.toString() ?? '') ?? DateTime.now(),
        avgScore: (json['avgScore'] as num?)?.toDouble() ?? 0,
        dominantEmotion: json['dominantEmotion']?.toString() ?? 'neutral',
        count: (json['count'] as num?)?.toInt() ?? 0,
      );
}
