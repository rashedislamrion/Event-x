import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StageView extends StatelessWidget {
  const StageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 16),
      child: Column(
        children: [
          Text(
            'STAGE',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.7,
            height: 48,
            child: CustomPaint(painter: _StageArcPainter()),
          ),
          const SizedBox(height: 8),
          Text(
            'YOU ARE HERE',
            style: GoogleFonts.inter(
              color: const Color(0xFF2979FF).withValues(alpha: 0.6),
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class _StageArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glowPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF2979FF), Color(0xFF42A5F5)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final arcPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF2979FF), Color(0xFF42A5F5)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Draw a downward convex arc (concave from audience perspective)
    final path = Path();
    final centerX = size.width / 2;
    final controlY = size.height + size.height * 0.3; // control point below

    path.moveTo(0, size.height * 0.4);
    path.quadraticBezierTo(centerX, controlY, size.width, size.height * 0.4);

    // Clipping so glow doesn't overflow
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(-20, -20, size.width + 40, size.height + 20));

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, arcPaint);

    // Small tick marks along the arc to indicate seats
    final tickPaint = Paint()
      ..color = const Color(0xFF42A5F5).withValues(alpha: 0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    for (int i = 1; i <= 7; i++) {
      final t = i / 8.0;
      final x = _quadX(0, centerX, size.width, t);
      final y = _quadY(size.height * 0.4, controlY, size.height * 0.4, t);
      // Direction perpendicular to the arc
      final dx = _quadDx(0, centerX, size.width, t);
      final dy = _quadDy(size.height * 0.4, controlY, size.height * 0.4, t);
      final len = sqrt(dx * dx + dy * dy);
      final nx = -dy / len;
      final ny = dx / len;

      canvas.drawLine(
        Offset(x + nx * 4, y + ny * 4),
        Offset(x - nx * 4, y - ny * 4),
        tickPaint,
      );
    }

    canvas.restore();
  }

  double _quadX(double x0, double cx, double x1, double t) {
    return (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1;
  }

  double _quadY(double y0, double cy, double y1, double t) {
    return (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1;
  }

  double _quadDx(double x0, double cx, double x1, double t) {
    return 2 * (1 - t) * (cx - x0) + 2 * t * (x1 - cx);
  }

  double _quadDy(double y0, double cy, double y1, double t) {
    return 2 * (1 - t) * (cy - y0) + 2 * t * (y1 - cy);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
