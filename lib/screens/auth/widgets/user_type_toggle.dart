import 'package:flutter/material.dart';

enum UserType { user, company }

class UserTypeToggle extends StatelessWidget {
  final UserType selectedType;
  final ValueChanged<UserType> onTypeChanged;

  const UserTypeToggle({
    super.key,
    required this.selectedType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTypeButton('👤 User', UserType.user),
        const SizedBox(width: 12),
        _buildTypeButton('🏢 Company', UserType.company),
      ],
    );
  }

  Widget _buildTypeButton(String label, UserType type) {
    final isSelected = selectedType == type;
    return GestureDetector(
      onTap: () => onTypeChanged(type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 150,
        height: 48,
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFFFF9966), Color(0xFFFF6B9D)],
                )
              : null,
          color: isSelected ? null : Colors.transparent,
          border: isSelected
              ? null
              : Border.all(color: const Color(0xFF616161)),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF616161),
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
