import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LegendWidget extends StatelessWidget {
  const LegendWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _LegendItem(
            color: Colors.transparent,
            borderColor: const Color(0xFF616161),
            label: 'Available',
            labelColor: const Color(0xFF9E9E9E),
          ),
          const SizedBox(width: 32),
          _LegendItem(
            color: const Color(0xFFFF9800),
            label: 'Selected',
            labelColor: Colors.white,
          ),
          const SizedBox(width: 32),
          _LegendItem(
            color: const Color(0xFF424242),
            label: 'Sold',
            labelColor: const Color(0xFF9E9E9E),
          ),
          const SizedBox(width: 32),
          _LegendItem(
            color: const Color(0xFF2979FF),
            label: 'Friend',
            labelColor: const Color(0xFF2979FF),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color? borderColor;
  final String label;
  final Color labelColor;

  const _LegendItem({
    required this.color,
    this.borderColor,
    required this.label,
    required this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: borderColor != null
                ? Border.all(color: borderColor!, width: 2)
                : null,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            color: labelColor,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
