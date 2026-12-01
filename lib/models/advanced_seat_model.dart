import 'package:flutter/material.dart';

/// Seat status for advanced seat map (separate from basic Seat model to avoid breaking existing code)
enum AdvancedSeatStatus { available, selected, sold, reserved }

/// Seat type categories for large venues
enum AdvancedSeatType { regular, vip, premium, wheelchair }

/// Represents a single seat in a large venue with canvas coordinates
class AdvancedSeat {
  final String id;
  final int row;
  final int column;
  final String section;
  final AdvancedSeatStatus status;
  final AdvancedSeatType type;
  final double x; // Canvas X coordinate
  final double y; // Canvas Y coordinate
  final double price;

  const AdvancedSeat({
    required this.id,
    required this.row,
    required this.column,
    required this.section,
    this.status = AdvancedSeatStatus.available,
    this.type = AdvancedSeatType.regular,
    required this.x,
    required this.y,
    required this.price,
  });

  AdvancedSeat copyWith({
    AdvancedSeatStatus? status,
    AdvancedSeatType? type,
  }) {
    return AdvancedSeat(
      id: id,
      row: row,
      column: column,
      section: section,
      status: status ?? this.status,
      type: type ?? this.type,
      x: x,
      y: y,
      price: price,
    );
  }
}

/// Represents a section within a large venue
class VenueSection {
  final String id;
  final String name;
  final Color color;
  final List<AdvancedSeat> seats;

  const VenueSection({
    required this.id,
    required this.name,
    required this.color,
    required this.seats,
  });
}

/// Represents the entire venue layout with all sections
class VenueLayout {
  final String id;
  final String name;
  final double width; // Total canvas width
  final double height; // Total canvas height
  final List<VenueSection> sections;

  const VenueLayout({
    required this.id,
    required this.name,
    required this.width,
    required this.height,
    required this.sections,
  });

  List<AdvancedSeat> get allSeats =>
      sections.expand((section) => section.seats).toList();

  int get totalSeats => allSeats.length;
}
