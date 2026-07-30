class ActivitySuggestion {
  final String type, title, description;
  ActivitySuggestion({required this.type, required this.title, required this.description});
  factory ActivitySuggestion.fromJson(Map<String, dynamic> json) =>
      ActivitySuggestion(type: json['type'] ?? '', title: json['title'] ?? '', description: json['description'] ?? '');
}

class DailyRecommendation {
  final String dominantEmotion;
  final String? personalNote;
  final List<ActivitySuggestion> activities;

  DailyRecommendation({required this.dominantEmotion, this.personalNote, required this.activities});

  factory DailyRecommendation.fromJson(Map<String, dynamic> json) => DailyRecommendation(
        dominantEmotion: json['dominantEmotion'] ?? 'neutral',
        personalNote: json['personalNote']?.toString(),
        activities: (json['activities'] as List<dynamic>? ?? [])
            .whereType<Map<String, dynamic>>()
            .map(ActivitySuggestion.fromJson)
            .toList(),
      );
}
