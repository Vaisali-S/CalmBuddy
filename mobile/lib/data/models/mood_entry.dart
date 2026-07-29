class MoodEntry {
  final DateTime date;
  final double avgScore; // -2..+2
  final String dominantEmotion;
  final int count;

  MoodEntry({required this.date, required this.avgScore, required this.dominantEmotion, required this.count});

  factory MoodEntry.fromJson(Map<String, dynamic> json) => MoodEntry(
        date: DateTime.parse(json['date']),
        avgScore: (json['avgScore'] as num).toDouble(),
        dominantEmotion: json['dominantEmotion'],
        count: json['count'],
      );
}