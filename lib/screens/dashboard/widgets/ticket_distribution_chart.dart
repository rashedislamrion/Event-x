import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../models/analytics_model.dart';

/// Donut pie chart showing ticket type distribution with tap-to-expand.
class TicketDistributionChart extends StatefulWidget {
  final List<TicketTypeData> data;

  const TicketDistributionChart({super.key, required this.data});

  @override
  State<TicketDistributionChart> createState() =>
      _TicketDistributionChartState();
}

class _TicketDistributionChartState extends State<TicketDistributionChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Row(
        children: [
          // Donut chart
          Expanded(
            flex: 3,
            child: PieChart(
              PieChartData(
                pieTouchData: PieTouchData(
                  touchCallback: (event, response) {
                    setState(() {
                      if (!event.isInterestedForInteractions ||
                          response == null ||
                          response.touchedSection == null) {
                        _touchedIndex = -1;
                        return;
                      }
                      _touchedIndex =
                          response.touchedSection!.touchedSectionIndex;
                    });
                  },
                ),
                sectionsSpace: 3,
                centerSpaceRadius: 36,
                sections: _buildSections(),
                startDegreeOffset: -90,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Legend
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.data.asMap().entries.map((entry) {
                final d = entry.value;
                final isTouched = entry.key == _touchedIndex;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isTouched ? 14 : 10,
                        height: isTouched ? 14 : 10,
                        decoration: BoxDecoration(
                          color: d.color,
                          borderRadius: BorderRadius.circular(3),
                          boxShadow: isTouched
                              ? [
                                  BoxShadow(
                                    color: d.color.withValues(alpha: 0.5),
                                    blurRadius: 6,
                                  )
                                ]
                              : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d.type,
                              style: TextStyle(
                                color: isTouched
                                    ? Colors.white
                                    : const Color(0xFF9E9E9E),
                                fontSize: 12,
                                fontWeight: isTouched
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                            Text(
                              '${d.count} (${d.percentage.toInt()}%)',
                              style: TextStyle(
                                color: isTouched
                                    ? d.color
                                    : const Color(0xFF616161),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    return widget.data.asMap().entries.map((entry) {
      final i = entry.key;
      final d = entry.value;
      final isTouched = i == _touchedIndex;
      final radius = isTouched ? 42.0 : 34.0;
      final fontSize = isTouched ? 13.0 : 10.0;

      return PieChartSectionData(
        value: d.percentage,
        title: '${d.percentage.toInt()}%',
        color: d.color,
        radius: radius,
        titleStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: const [
            Shadow(color: Colors.black26, blurRadius: 4),
          ],
        ),
        titlePositionPercentageOffset: 0.55,
        borderSide: isTouched
            ? BorderSide(color: Colors.white.withValues(alpha: 0.3), width: 2)
            : BorderSide.none,
      );
    }).toList();
  }
}
