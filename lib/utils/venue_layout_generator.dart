import 'dart:math';
import 'package:flutter/material.dart';
import '../models/advanced_seat_model.dart';

/// Generates mock venue layouts for large venues (50k+ seats)
class VenueLayoutGenerator {
  /// Generate a large stadium layout (e.g., Army Stadium)
  static VenueLayout generateLargeVenue({
    String id = 'army-stadium',
    String name = 'Army Stadium',
    int totalSeats = 50000,
  }) {
    final sections = <VenueSection>[];
    const canvasWidth = 2000.0;
    const canvasHeight = 1600.0;

    // Section A: VIP (Front center, 5000 seats)
    sections.add(_generateSection(
      id: 'A',
      name: 'VIP Section',
      color: const Color(0xFFFF9800),
      startX: 400,
      startY: 900,
      rows: 50,
      seatsPerRow: 100,
      seatType: AdvancedSeatType.vip,
      price: 2000,
    ));

    // Section B: Premium (Behind VIP, 10000 seats)
    sections.add(_generateSection(
      id: 'B',
      name: 'Premium Section',
      color: const Color(0xFF2979FF),
      startX: 200,
      startY: 600,
      rows: 100,
      seatsPerRow: 100,
      seatType: AdvancedSeatType.premium,
      price: 1500,
    ));

    // Section C: Regular Left (15000 seats)
    sections.add(_generateSection(
      id: 'C',
      name: 'Regular Left',
      color: const Color(0xFF4CAF50),
      startX: 50,
      startY: 150,
      rows: 150,
      seatsPerRow: 100,
      seatType: AdvancedSeatType.regular,
      price: 800,
    ));

    // Section D: Regular Right (15000 seats)
    sections.add(_generateSection(
      id: 'D',
      name: 'Regular Right',
      color: const Color(0xFF9C27B0),
      startX: 1050,
      startY: 150,
      rows: 150,
      seatsPerRow: 100,
      seatType: AdvancedSeatType.regular,
      price: 800,
    ));

    // Section E: Back (5000 seats)
    sections.add(_generateSection(
      id: 'E',
      name: 'Back Section',
      color: const Color(0xFFE91E63),
      startX: 500,
      startY: 50,
      rows: 50,
      seatsPerRow: 100,
      seatType: AdvancedSeatType.regular,
      price: 500,
    ));

    return VenueLayout(
      id: id,
      name: name,
      width: canvasWidth,
      height: canvasHeight,
      sections: sections,
    );
  }

  static VenueSection _generateSection({
    required String id,
    required String name,
    required Color color,
    required double startX,
    required double startY,
    required int rows,
    required int seatsPerRow,
    required AdvancedSeatType seatType,
    required double price,
  }) {
    final seats = <AdvancedSeat>[];
    const seatSize = 8.0;
    const seatGap = 2.0;
    final random = Random(42 + id.codeUnitAt(0)); // Seed per section

    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < seatsPerRow; col++) {
        // Randomly mark ~15% as sold
        final isSold = random.nextDouble() < 0.15;

        final seat = AdvancedSeat(
          id: '$id-${row + 1}-${col + 1}',
          row: row + 1,
          column: col + 1,
          section: id,
          x: startX + (col * (seatSize + seatGap)),
          y: startY + (row * (seatSize + seatGap)),
          status:
              isSold ? AdvancedSeatStatus.sold : AdvancedSeatStatus.available,
          type: seatType,
          price: price,
        );

        seats.add(seat);
      }
    }

    return VenueSection(
      id: id,
      name: name,
      color: color,
      seats: seats,
    );
  }
}
