import 'package:flutter/material.dart';
import '../../../models/analytics_model.dart';

/// Horizontal funnel visualization for check-in conversion stages.
class CheckInFunnelChart extends StatelessWidget {
  final List<CheckInFunnelData> data;

  const CheckInFunnelChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text('No data', style: TextStyle(color: Color(0xFF9E9E9E))),
        ),
      );
    }

    final colors = [
      const Color(0xFF2979FF),
      const Color(0xFF00BCD4),
      const Color(0xFF4CAF50),
      const Color(0xFF66BB6A),
    ];

    return Column(
      children: data.asMap().entries.map((entry) {
        final i = entry.key;
        final d = entry.value;
        final color = colors[i % colors.length];
        final barFraction = d.percentage / 100;

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Label row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    d.stage,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '${d.count}',
                        style: TextStyle(
                          color: color,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${d.percentage.toInt()}%',
                          style: TextStyle(
                            color: color,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Animated bar
              LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      // Track
                      Container(
                        height: 10,
                        width: constraints.maxWidth,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      // Fill
                      AnimatedContainer(
                        duration: Duration(milliseconds: 600 + i * 150),
                        curve: Curves.easeOutCubic,
                        height: 10,
                        width: constraints.maxWidth * barFraction,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              color,
                              color.withValues(alpha: 0.6),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              // Drop-off indicator
              if (i > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    '↓ ${(data[i - 1].percentage - d.percentage).toStringAsFixed(0)}% drop-off',
                    style: const TextStyle(
                      color: Color(0xFF616161),
                      fontSize: 10,
                    ),
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
