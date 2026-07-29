import 'package:flutter/material.dart';

class EmotionStyle {
  static const _colors = {
    joy: Color(0xFFF5C56B),
    pride: Color(0xFFF5C56B),
    gratitude: Color(0xFF8FC9A9),
    calm: Color(0xFF8FC9A9),
    neutral: Color(0xFFB8B6C4),
    disappointment: Color(0xFFFF9B7A),
    loneliness: Color(0xFFFF9B7A),
    anxiety: Color(0xFFFF9B7A),
    sadness: Color(0xFF8892C9),
    overwhelm: Color(0xFF8892C9),
    anger: Color(0xFFE0637A),
  };
  static Color colorFor(String emotion) => _colors[emotion] ?? _colors['neutral']!;

  static const joy = 'joy', pride = 'pride', gratitude = 'gratitude', calm = 'calm', neutral = 'neutral',
      disappointment = 'disappointment', loneliness = 'loneliness', anxiety = 'anxiety',
      sadness = 'sadness', overwhelm = 'overwhelm', anger = 'anger';
}