import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class ComfortCard extends StatelessWidget {
  final String message;
  final String persona;
  final VoidCallback onDismiss;

  const ComfortCard({super.key, required this.message, required this.persona, required this.onDismiss});

  String get _label => persona == 'Self' ? 'A note from your own heart' : 'A message from your $persona';

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppGradients.accent(c),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: c.accentStart.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(_label, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
              const Spacer(),
              InkWell(onTap: onDismiss, child: const Icon(Icons.close, color: Colors.white70, size: 18)),
            ],
          ),
          const SizedBox(height: 10),
          Text(message, style: const TextStyle(color: Colors.white, fontSize: 16, fontStyle: FontStyle.italic, height: 1.4)),
        ],
      ),
    );
  }
}
