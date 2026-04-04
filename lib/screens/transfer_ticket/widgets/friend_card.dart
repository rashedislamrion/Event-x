import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';

class FriendCard extends StatelessWidget {
  final Friend friend;
  final VoidCallback onTap;

  const FriendCard({super.key, required this.friend, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.cardGrey,
          borderRadius: BorderRadius.circular(12),
          border: friend.isSelected
              ? Border.all(color: Colors.orange.withValues(alpha: 0.5), width: 1)
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: friend.isSelected
                    ? Border.all(color: Colors.orange, width: 2)
                    : null,
                color: _getPlaceholderColor(friend.name),
              ),
              child: ClipOval(
                child: friend.avatarUrl != null
                    ? Image.network(friend.avatarUrl!, fit: BoxFit.cover)
                    : Center(
                        child: Text(
                          friend.name[0].toUpperCase(),
                          style: AppTypography.subtitle(
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    friend.name,
                    style: AppTypography.subtitle(
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    friend.username,
                    style: AppTypography.label(
                      color: AppColors.textGrey,
                      size: 13,
                    ),
                  ),
                ],
              ),
            ),
            _CustomRadio(isSelected: friend.isSelected),
          ],
        ),
      ),
    );
  }

  Color _getPlaceholderColor(String name) {
    final colors = [
      Colors.blue,
      Colors.purple,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
    ];
    return colors[name.length % colors.length];
  }
}

class _CustomRadio extends StatelessWidget {
  final bool isSelected;

  const _CustomRadio({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? Colors.orange : const Color(0xFF616161),
          width: 2,
        ),
      ),
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isSelected ? 12 : 0,
          height: isSelected ? 12 : 0,
          decoration: const BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
