import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../theme/app_theme.dart';

class ExploreSearchBar extends StatefulWidget {
  const ExploreSearchBar({super.key});

  @override
  State<ExploreSearchBar> createState() => _ExploreSearchBarState();
}

class _ExploreSearchBarState extends State<ExploreSearchBar> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (focused) => setState(() => _isFocused = focused),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          // Todo: Open search screen
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 52,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.cardGrey,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isFocused
                  ? AppColors.primaryBlue
                  : Colors.white.withValues(alpha: 0.05),
              width: 1.5,
            ),
            boxShadow: _isFocused ? AppDecoration.blueGlow : null,
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppColors.textGrey),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Search events, artists, venues...",
                  style: AppTypography.body(
                    color: AppColors.textGrey,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
