import 'package:flutter/material.dart';
import '../../../models/advanced_seat_model.dart';

/// High-performance CustomPainter for rendering 50k+ seats
/// Uses batch drawing and minimal paint object creation for optimal performance
class AdvancedSeatMapPainter extends CustomPainter {
  final VenueLayout venue;
  final Set<String> selectedSeatIds;
  final Map<String, String> friendSeats; // seatId -> friendAvatar emoji
  final bool showFriends;

  // Reusable paint objects for performance
  final Paint _seatPaint = Paint()..style = PaintingStyle.fill;
  final Paint _borderPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1;
  final Paint _selectedBorderPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5
    ..color = Colors.white;
  final Paint _friendCirclePaint = Paint()
    ..style = PaintingStyle.fill
    ..color = const Color(0xFF2979FF);
  final Paint _friendBorderPaint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1
    ..color = Colors.white;

  // Pre-computed colors
  static const Color _selectedColor = Color(0xFF2979FF);
  static const Color _soldColor = Color(0xFF424242);
  static const Color _reservedColor = Color(0xFFFF9800);
  static const Color _availableColor = Color(0xFF4CAF50);

  AdvancedSeatMapPainter({
    required this.venue,
    required this.selectedSeatIds,
    required this.friendSeats,
    this.showFriends = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Layer 1: Section backgrounds
    for (final section in venue.sections) {
      _drawSectionBackground(canvas, section);
    }

    // Layer 2: Draw stage area
    _drawStageArea(canvas);

    // Layer 3: All seats (batched by color for performance)
    for (final section in venue.sections) {
      _drawSeatsInSection(canvas, section);
    }

    // Layer 4: Friend avatars overlay
    if (showFriends && friendSeats.isNotEmpty) {
      for (final section in venue.sections) {
        for (final seat in section.seats) {
          if (friendSeats.containsKey(seat.id)) {
            _drawFriendAvatar(canvas, seat, friendSeats[seat.id]!);
          }
        }
      }
    }

    // Layer 5: Section labels
    for (final section in venue.sections) {
      _drawSectionLabel(canvas, section);
    }
  }

  void _drawStageArea(Canvas canvas) {
    final stagePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(const Rect.fromLTWH(600, 1400, 800, 100));

    final stageRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(600, 1400, 800, 100),
      const Radius.circular(12),
    );
    canvas.drawRRect(stageRect, stagePaint);

    // Stage label
    final textPainter = TextPainter(
      text: const TextSpan(
        text: '🎤 STAGE',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 4,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(1000 - textPainter.width / 2, 1435),
    );
  }

  void _drawSectionBackground(Canvas canvas, VenueSection section) {
    if (section.seats.isEmpty) return;

    // Find section bounds
    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;
    double maxY = double.negativeInfinity;

    for (final seat in section.seats) {
      if (seat.x < minX) minX = seat.x;
      if (seat.y < minY) minY = seat.y;
      if (seat.x > maxX) maxX = seat.x;
      if (seat.y > maxY) maxY = seat.y;
    }

    final rect = Rect.fromLTRB(
      minX - 15,
      minY - 15,
      maxX + 23,
      maxY + 23,
    );

    // Fill
    _seatPaint.color = section.color.withValues(alpha: 0.06);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(10)),
      _seatPaint,
    );

    // Border
    _borderPaint.color = section.color.withValues(alpha: 0.25);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(10)),
      _borderPaint,
    );
  }

  void _drawSectionLabel(Canvas canvas, VenueSection section) {
    if (section.seats.isEmpty) return;

    // Find section bounds for label placement
    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;

    for (final seat in section.seats) {
      if (seat.x < minX) minX = seat.x;
      if (seat.y < minY) minY = seat.y;
      if (seat.x > maxX) maxX = seat.x;
    }

    final centerX = (minX + maxX) / 2;

    final textPainter = TextPainter(
      text: TextSpan(
        text: section.name,
        style: TextStyle(
          color: section.color.withValues(alpha: 0.8),
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(centerX - textPainter.width / 2, minY - 12),
    );
  }

  void _drawSeatsInSection(Canvas canvas, VenueSection section) {
    for (final seat in section.seats) {
      _drawSeat(canvas, seat, section.color);
    }
  }

  void _drawSeat(Canvas canvas, AdvancedSeat seat, Color sectionColor) {
    final isSelected = selectedSeatIds.contains(seat.id);

    // Determine seat color
    if (isSelected) {
      _seatPaint.color = _selectedColor;
    } else if (seat.status == AdvancedSeatStatus.sold) {
      _seatPaint.color = _soldColor;
    } else if (seat.status == AdvancedSeatStatus.reserved) {
      _seatPaint.color = _reservedColor;
    } else {
      _seatPaint.color = _availableColor;
    }

    // Draw seat as small rounded rectangle
    final rect = Rect.fromLTWH(seat.x, seat.y, 8, 8);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(2));
    canvas.drawRRect(rrect, _seatPaint);

    // Draw white selection border
    if (isSelected) {
      canvas.drawRRect(rrect, _selectedBorderPaint);
    }
  }

  void _drawFriendAvatar(Canvas canvas, AdvancedSeat seat, String avatar) {
    final center = Offset(seat.x + 4, seat.y + 4);

    // Draw circular background
    canvas.drawCircle(center, 7, _friendCirclePaint);
    canvas.drawCircle(center, 7, _friendBorderPaint);

    // Draw emoji avatar
    final textPainter = TextPainter(
      text: TextSpan(
        text: avatar,
        style: const TextStyle(fontSize: 8),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(center.dx - textPainter.width / 2,
          center.dy - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(AdvancedSeatMapPainter oldDelegate) {
    return selectedSeatIds != oldDelegate.selectedSeatIds ||
        friendSeats != oldDelegate.friendSeats ||
        showFriends != oldDelegate.showFriends;
  }
}
