import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class BalanceCard extends StatelessWidget {
  final int points;

  const BalanceCard({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF1744), Color(0xFFE91E63)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF1744).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background subtle pattern or glow
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Available Points",
                  style: AppTypography.label(
                    color: Colors.white.withValues(alpha: 0.7),
                    size: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "$points pts",
                  style: AppTypography.title(size: 36, color: Colors.white),
                ),
                const Spacer(),
                Row(
                  children: [
                    _buildButton(
                      "Top Up",
                      Colors.white,
                      const Color(0xFFFF1744),
                    ),
                    const SizedBox(width: 12),
                    _buildButton(
                      "Redeem",
                      Colors.transparent,
                      Colors.white,
                      isOutlined: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    String text,
    Color bgColor,
    Color textColor, {
    bool isOutlined = false,
  }) {
    return Container(
      width: 100,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: isOutlined ? Border.all(color: Colors.white, width: 1) : null,
      ),
      child: Center(
        child: Text(
          text,
          style: AppTypography.label(
            color: textColor,
            size: 14,
          ).copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
