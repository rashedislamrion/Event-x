import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../theme/app_theme.dart';

class ExploreCategoryChips extends StatefulWidget {
  const ExploreCategoryChips({super.key});

  @override
  State<ExploreCategoryChips> createState() => _ExploreCategoryChipsState();
}

class _ExploreCategoryChipsState extends State<ExploreCategoryChips> {
  final List<String> categories = [
    "All",
    "Music",
    "Sports",
    "Comedy",
    "Theatre",
    "Festivals",
  ];
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(bottom: 24, top: 8),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;

          return GestureDetector(
            onTap: () {
              if (selectedCategory != category) {
                HapticFeedback.selectionClick();
                setState(() {
                  selectedCategory = category;
                });
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: isSelected
                  ? BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppDecoration.blueGlow,
                    )
                  : BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
              child: Center(
                child: Text(
                  category,
                  style: isSelected
                      ? AppTypography.label(color: Colors.white, size: 14)
                      : AppTypography.label(size: 14),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
