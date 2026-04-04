import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/seat_model.dart';

class SelectionBottomBar extends StatelessWidget {
  final List<Seat> selectedSeats;
  final VoidCallback onCheckout;

  const SelectionBottomBar({
    super.key,
    required this.selectedSeats,
    required this.onCheckout,
  });

  String get _seatDetails {
    if (selectedSeats.isEmpty) return '—';
    const rowLabels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

    // Group by row
    final byRow = <int, List<int>>{};
    for (final seat in selectedSeats) {
      byRow.putIfAbsent(seat.row, () => []).add(seat.number);
    }

    final parts = <String>[];
    for (final entry in byRow.entries) {
      final rowLabel = rowLabels[entry.key];
      final nums = entry.value..sort();
      parts.add(
        'Row $rowLabel, Seat${nums.length > 1 ? 's' : ''} ${nums.join(', ')}',
      );
    }
    return parts.join(' • ');
  }

  int get _totalPrice => selectedSeats.length * 500;

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedSeats.isNotEmpty;
    final count = selectedSeats.length;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0D),
        border: Border(top: BorderSide(color: Color(0xFF2A2A2A), width: 1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Selection info row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: ticket count + seat info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selected',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF9E9E9E),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            '$count ${count == 1 ? 'Ticket' : 'Tickets'}',
                            key: ValueKey(count),
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _seatDetails,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF9E9E9E),
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Right: price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Total Price',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          '৳$_totalPrice',
                          key: ValueKey(_totalPrice),
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2979FF),
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Checkout button
              _CheckoutButton(enabled: hasSelection, onTap: onCheckout),
            ],
          ),
        ),
      ),
    );
  }
}

class _CheckoutButton extends StatefulWidget {
  final bool enabled;
  final VoidCallback onTap;

  const _CheckoutButton({required this.enabled, required this.onTap});

  @override
  State<_CheckoutButton> createState() => _CheckoutButtonState();
}

class _CheckoutButtonState extends State<_CheckoutButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.95,
      upperBound: 1.0,
    )..value = 1.0;
    _scaleAnim = _controller;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.enabled ? (_) => _controller.reverse() : null,
      onTapUp: widget.enabled ? (_) => _controller.forward() : null,
      onTapCancel: () => _controller.forward(),
      onTap: widget.enabled ? widget.onTap : null,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 52,
          decoration: BoxDecoration(
            gradient: widget.enabled
                ? const LinearGradient(
                    colors: [Color(0xFF2979FF), Color(0xFF1E88E5)],
                  )
                : null,
            color: widget.enabled ? null : const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(12),
            boxShadow: widget.enabled
                ? [
                    BoxShadow(
                      color: const Color(0xFF2979FF).withValues(alpha: 0.35),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              'Checkout',
              style: GoogleFonts.inter(
                color: widget.enabled
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.4),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
