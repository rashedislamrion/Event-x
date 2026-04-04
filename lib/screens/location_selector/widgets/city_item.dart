import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/city_model.dart';

class CityItem extends StatelessWidget {
  final City city;
  final bool isSelected;
  final VoidCallback onTap;

  const CityItem({
    super.key,
    required this.city,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1A1A1A).withValues(alpha: 0.8)
              : Colors.transparent,
          border: isSelected
              ? Border.all(
                  color: const Color(0xFF2979FF).withValues(alpha: 0.3),
                  width: 1,
                )
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF2979FF).withValues(alpha: 0.05),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              city.name,
              style:
                  AppTypography.subtitle(
                    size: 16,
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.9),
                  ).copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF2979FF),
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
