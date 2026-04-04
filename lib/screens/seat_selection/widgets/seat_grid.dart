import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/seat_model.dart';
import 'seat_widget.dart';

class SeatGrid extends StatelessWidget {
  final List<Seat> seats;
  final void Function(Seat) onSeatTap;

  const SeatGrid({super.key, required this.seats, required this.onSeatTap});

  static const _rowLabels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

  void _handleSeatTap(BuildContext context, Seat seat) {
    if (seat.status == SeatStatus.sold || seat.status == SeatStatus.vip) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'This seat is already booked',
            style: GoogleFonts.inter(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1A1A1A),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    onSeatTap(seat);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // Calculate seat size responsively
    // 8 seats + 1 aisle gap + 2 row-label columns + padding
    final availableWidth = screenWidth - 48; // 24dp padding each side
    final seatSize =
        ((availableWidth - 30 /* row label col */ - 16 /* aisle */ ) / 8.5)
            .clamp(32.0, 44.0);
    final seatSpacingH = ((availableWidth - 30 - seatSize * 8 - 16) / 7).clamp(
      6.0,
      14.0,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: List.generate(8, (rowIndex) {
          final rowSeats = seats.sublist(rowIndex * 8, rowIndex * 8 + 8);
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Row label
                SizedBox(
                  width: 20,
                  child: Text(
                    _rowLabels[rowIndex],
                    style: GoogleFonts.inter(
                      color: const Color(0xFF616161),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 10),
                // Left half (seats 1-4)
                ...List.generate(4, (s) {
                  final seat = rowSeats[s];
                  return Padding(
                    padding: EdgeInsets.only(right: s < 3 ? seatSpacingH : 0),
                    child: SeatWidget(
                      key: ValueKey(seat.id),
                      seat: seat,
                      size: seatSize,
                      onTap: () => _handleSeatTap(context, seat),
                    ),
                  );
                }),
                // Centre aisle
                const SizedBox(width: 16),
                // Right half (seats 5-8)
                ...List.generate(4, (s) {
                  final seat = rowSeats[s + 4];
                  return Padding(
                    padding: EdgeInsets.only(left: s > 0 ? seatSpacingH : 0),
                    child: SeatWidget(
                      key: ValueKey(seat.id),
                      seat: seat,
                      size: seatSize,
                      onTap: () => _handleSeatTap(context, seat),
                    ),
                  );
                }),
              ],
            ),
          );
        }),
      ),
    );
  }
}
