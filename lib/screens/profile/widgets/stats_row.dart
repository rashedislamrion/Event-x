import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../theme/app_theme.dart';
import '../../../models/user_model.dart';

class StatsRow extends StatelessWidget {
  final UserModel user;

  const StatsRow({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem(user.eventsCount.toString(), "Events", 0),
          _buildDivider(),
          _buildStatItem(user.ticketsCount.toString(), "Tickets", 1),
          _buildDivider(),
          _buildStatItem(user.followingCount.toString(), "Following", 2),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withValues(alpha: 0.1),
    );
  }

  Widget _buildStatItem(String value, String label, int index) {
    return Column(
      children: [
        Text(value, style: AppTypography.title(size: 22))
            .animate(delay: (400 + index * 100).ms)
            .fadeIn()
            .slideY(begin: 0.2, end: 0),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.label(color: AppColors.textGrey, size: 12),
        ),
      ],
    );
  }
}
