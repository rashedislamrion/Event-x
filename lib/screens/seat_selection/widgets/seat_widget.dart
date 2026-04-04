import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/seat_model.dart';

class SeatWidget extends StatefulWidget {
  final Seat seat;
  final VoidCallback? onTap;
  final double size;

  const SeatWidget({super.key, required this.seat, this.onTap, this.size = 36});

  @override
  State<SeatWidget> createState() => _SeatWidgetState();
}

class _SeatWidgetState extends State<SeatWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onTap == null) return;
    HapticFeedback.selectionClick();
    _controller.forward(from: 0);
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final seat = widget.seat;
    final size = widget.size;
    final isTappable = seat.status == SeatStatus.available || seat.isSelected;

    return Semantics(
      label:
          'Seat ${seat.id}, ${seat.status.name}, ${seat.isSelected ? "selected, tap to deselect" : "tap to select"}',
      button: isTappable,
      child: GestureDetector(
        onTap: widget.onTap != null ? _handleTap : null,
        child: ScaleTransition(
          scale: _scaleAnim,
          child: SizedBox(
            width: size,
            height: size,
            child: _buildSeatContent(seat, size),
          ),
        ),
      ),
    );
  }

  Widget _buildSeatContent(Seat seat, double size) {
    if (seat.status == SeatStatus.vip && seat.avatarUrl != null) {
      return _VipSeat(seat: seat, size: size);
    }

    if (seat.isSelected) {
      return _SelectedSeat(size: size);
    }

    if (seat.status == SeatStatus.sold) {
      return _SoldSeat(size: size);
    }

    return _AvailableSeat(size: size);
  }
}

class _AvailableSeat extends StatelessWidget {
  final double size;
  const _AvailableSeat({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF616161), width: 2),
        color: Colors.transparent,
      ),
    );
  }
}

class _SelectedSeat extends StatelessWidget {
  final double size;
  const _SelectedSeat({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFFF9800),
        border: Border.all(color: const Color(0xFFFF9800), width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: 0.4),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Icon(Icons.check, color: Colors.white, size: size * 0.5),
    );
  }
}

class _SoldSeat extends StatelessWidget {
  final double size;
  const _SoldSeat({required this.size});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF424242),
        ),
        child: Icon(Icons.close, color: Colors.white38, size: size * 0.4),
      ),
    );
  }
}

class _VipSeat extends StatelessWidget {
  final Seat seat;
  final double size;
  const _VipSeat({required this.seat, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF2979FF), width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2979FF).withValues(alpha: 0.4),
            blurRadius: 6,
          ),
        ],
      ),
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: seat.avatarUrl!,
          fit: BoxFit.cover,
          placeholder: (context, _) => Container(
            color: const Color(0xFF1A1A1A),
            child: Icon(
              Icons.person,
              color: const Color(0xFF2979FF),
              size: size * 0.5,
            ),
          ),
          errorWidget: (context, url, _) => Container(
            color: const Color(0xFF1A1A2E),
            child: Center(
              child: Text(
                seat.id,
                style: GoogleFonts.inter(
                  color: const Color(0xFF2979FF),
                  fontSize: size * 0.28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
