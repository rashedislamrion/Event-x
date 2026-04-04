import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class RecipientInput extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onChanged;

  const RecipientInput({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            "RECIPIENT",
            style: AppTypography.label(
              color: const Color(0xFF757575),
              size: 12,
            ).copyWith(letterSpacing: 1.5),
          ),
        ),
        Container(
          height: 52,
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
              hintText: "Name, @username or email",
              hintStyle: AppTypography.body(
                size: 15,
                color: AppColors.textGrey,
              ),
              prefixIcon: const Icon(
                Icons.person_outline,
                color: AppColors.textGrey,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
