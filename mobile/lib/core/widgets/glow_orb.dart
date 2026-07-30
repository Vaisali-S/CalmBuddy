import 'package:flutter/material.dart';
import '../../config/theme.dart';

class GlowOrb extends StatelessWidget {
  final double size;
  const GlowOrb({super.key, this.size = 96});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppGradients.accent(c),
        boxShadow: [
          BoxShadow(color: c.accentStart.withValues(alpha: 0.4), blurRadius: 40, spreadRadius: 4),
        ],
      ),
    );
  }
}
