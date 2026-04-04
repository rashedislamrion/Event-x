import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class LocationSearch extends StatelessWidget {
  final Function(String) onChanged;
  final TextEditingController controller;

  const LocationSearch({
    super.key,
    required this.onChanged,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTypography.body(size: 15, color: Colors.white),
        decoration: InputDecoration(
          hintText: "Find a city...",
          hintStyle: AppTypography.body(
            size: 15,
            color: const Color(0xFF616161),
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xFF616161),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}
