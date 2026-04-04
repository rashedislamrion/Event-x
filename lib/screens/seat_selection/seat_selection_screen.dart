import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/event_model.dart';
import '../../models/seat_model.dart';
import 'widgets/stage_view.dart';
import 'widgets/seat_grid.dart';
import 'widgets/legend_widget.dart';
import 'widgets/selection_bottom_bar.dart';

class SeatSelectionScreen extends StatefulWidget {
  final Event event;

  const SeatSelectionScreen({super.key, required this.event});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late List<Seat> _seats;
  List<Seat> get _selected => _seats.where((s) => s.isSelected).toList();

  static const _maxSeats = 10;

  @override
  void initState() {
    super.initState();
    _seats = generateDummySeats();
  }

  void _onSeatTap(Seat tapped) {
    final index = _seats.indexWhere((s) => s.id == tapped.id);
    if (index == -1) return;

    final seat = _seats[index];

    // If already selected → deselect
    if (seat.isSelected) {
      setState(() => _seats[index] = seat.copyWith(isSelected: false));
      return;
    }

    // Check max limit
    if (_selected.length >= _maxSeats) {
      _showMaxDialog();
      return;
    }

    setState(() => _seats[index] = seat.copyWith(isSelected: true));
  }

  void _showMaxDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Limit Reached',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'You can select up to $_maxSeats seats only.',
          style: GoogleFonts.inter(color: const Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: GoogleFonts.inter(color: const Color(0xFF2979FF)),
            ),
          ),
        ],
      ),
    );
  }

  void _onCheckout() {
    if (_selected.isEmpty) return;

    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF2979FF).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.rocket_launch_rounded,
                color: Color(0xFF2979FF),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Payment Screen',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment screen coming soon!',
              style: GoogleFonts.inter(color: const Color(0xFF9E9E9E)),
            ),
            const SizedBox(height: 12),
            _summaryRow('Seats', _selected.map((s) => s.id).join(', ')),
            _summaryRow('Total', '৳${_selected.length * 500}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.inter(color: const Color(0xFF2979FF)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: GoogleFonts.inter(
              color: const Color(0xFF9E9E9E),
              fontSize: 13,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Column(
        children: [
          // ── HEADER ──
          _Header(event: widget.event),

          // ── SCROLLABLE CONTENT ──
          Expanded(
            child: RepaintBoundary(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Stage
                    const StageView(),

                    // Seat grid section heading
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
                      child: Row(
                        children: [
                          Text(
                            'Choose Your Seats',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1A1A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${_selected.length}/$_maxSeats',
                              style: GoogleFonts.inter(
                                color: _selected.length >= _maxSeats
                                    ? const Color(0xFFFF9800)
                                    : const Color(0xFF9E9E9E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Seat Grid
                    SeatGrid(seats: _seats, onSeatTap: _onSeatTap),

                    // Legend
                    const LegendWidget(),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),

          // ── BOTTOM BAR ──
          SelectionBottomBar(selectedSeats: _selected, onCheckout: _onCheckout),
        ],
      ),
    );
  }
}

// ── HEADER WIDGET ────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final Event event;
  const _Header({required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(bottom: BorderSide(color: Color(0xFF1A1A1A), width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 68,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Back button
              Positioned(
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF2A2A2A),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),

              // Center title
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Select Seats',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.title} • ${event.venue}',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF9E9E9E),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
