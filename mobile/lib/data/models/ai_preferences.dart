class AIPreferences {
  final String companionStyle; // Motivational, Supportive, Friendly
  final String voice; // Ara, Eve, Ron, Clara
  final List<String> reminderTimes; // Morning, Afternoon, Night
  final bool memoryEnabled;
  final bool notificationsEnabled;
  final String comfortVoice; // NEW: Self, Mom, Dad, Best Friend, Partner, Sibling, Mentor, Custom
  final String? comfortVoiceCustomName;

  const AIPreferences({
    this.companionStyle = 'Supportive',
    this.voice = 'Ara',
    this.reminderTimes = const ['Morning'],
    this.memoryEnabled = true,
    this.notificationsEnabled = true,
    this.comfortVoice = 'Self',
    this.comfortVoiceCustomName,
  });

  Map<String, dynamic> toJson() => {
        'companionStyle': companionStyle,
        'voice': voice,
        'reminderTimes': reminderTimes,
        'memoryEnabled': memoryEnabled,
        'notificationsEnabled': notificationsEnabled,
        'comfortVoice': comfortVoice,
        'comfortVoiceCustomName': comfortVoiceCustomName,
      };

  factory AIPreferences.fromJson(Map<String, dynamic> json) => AIPreferences(
        companionStyle: json['companionStyle'] ?? 'Supportive',
        voice: json['voice'] ?? 'Ara',
        reminderTimes: (json['reminderTimes'] as List<dynamic>? ?? ['Morning'])
            .map((item) => item.toString())
            .toList(),
        memoryEnabled: json['memoryEnabled'] ?? true,
        notificationsEnabled: json['notificationsEnabled'] ?? true,
        comfortVoice: json['comfortVoice'] ?? 'Self',
        comfortVoiceCustomName: json['comfortVoiceCustomName']?.toString(),
      );
}
