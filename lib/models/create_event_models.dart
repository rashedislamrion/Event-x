import 'package:flutter/material.dart';

/// Categories for event creation form.
/// Separate from the main Event model to avoid breaking existing code.
enum EventFormCategory {
  concert('Concert', '🎵', Icons.music_note),
  sports('Sports', '⚽', Icons.sports),
  comedy('Comedy', '😂', Icons.sentiment_very_satisfied),
  festival('Festival', '🎉', Icons.celebration),
  conference('Conference', '💼', Icons.business_center),
  theater('Theater', '🎭', Icons.theater_comedy),
  workshop('Workshop', '🛠️', Icons.build),
  other('Other', '📌', Icons.category);

  final String label;
  final String emoji;
  final IconData icon;

  const EventFormCategory(this.label, this.emoji, this.icon);

  String get displayName => '$emoji $label';
}

/// Status tracking for the form itself.
enum EventFormStatus { draft, publishing, published }

/// Colors available for ticket tiers.
class TicketTierColors {
  static const List<Color> options = [
    Color(0xFF2979FF), // Blue
    Color(0xFF4CAF50), // Green
    Color(0xFFFF9800), // Orange
    Color(0xFFE91E63), // Pink
    Color(0xFF9C27B0), // Purple
    Color(0xFF00BCD4), // Cyan
    Color(0xFFFF5722), // Deep Orange
    Color(0xFF607D8B), // Blue Grey
  ];

  static Color forIndex(int index) => options[index % options.length];
}
