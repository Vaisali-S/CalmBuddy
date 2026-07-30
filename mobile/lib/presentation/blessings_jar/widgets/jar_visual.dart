import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class JarVisual extends StatelessWidget {
  final int count;
  final int capacity; // visual fill reference (next milestone or 10)

  const JarVisual({super.key, required this.count, required this.capacity});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).calmColors;
    final fillRatio = (count / capacity).clamp(0.03, 1.0);

    return SizedBox(
      height: 220,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          ClipPath(
            clipper: _JarClipper(),
            child: Container(
              width: 160, height: 200,
              color: c.surface,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    height: 200 * fillRatio,
                    width: 160,
                    decoration: BoxDecoration(gradient: AppGradients.accent(c)),
                  ),
                ],
              ),
            ),
          ),
          CustomPaint(size: const Size(160, 200), painter: _JarOutlinePainter(color: c.textMuted.withValues(alpha: 0.3))),
          Positioned(
            bottom: 90,
            child: Text('$count', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: fillRatio > 0.45 ? Colors.white : c.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _JarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    const r = 24.0;
    path.moveTo(0, r);
    path.quadraticBezierTo(0, 0, r, 0);
    path.lineTo(size.width - r, 0);
    path.quadraticBezierTo(size.width, 0, size.width, r);
    path.lineTo(size.width, size.height - r);
    path.quadraticBezierTo(size.width, size.height, size.width - r, size.height);
    path.lineTo(r, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - r);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _JarOutlinePainter extends CustomPainter {
  final Color color;
  _JarOutlinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 3;
    const r = 24.0;
    final path = Path();
    path.moveTo(0, r);
    path.quadraticBezierTo(0, 0, r, 0);
    path.lineTo(size.width - r, 0);
    path.quadraticBezierTo(size.width, 0, size.width, r);
    path.lineTo(size.width, size.height - r);
    path.quadraticBezierTo(size.width, size.height, size.width - r, size.height);
    path.lineTo(r, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - r);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
