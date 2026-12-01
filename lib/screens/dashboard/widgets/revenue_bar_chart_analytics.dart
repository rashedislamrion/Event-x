import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../../models/analytics_model.dart';

/// Bar chart showing revenue per event with touch tooltips.
class RevenueBarChartAnalytics extends StatefulWidget {
  final List<EventRevenueData> data;
  const RevenueBarChartAnalytics({super.key, required this.data});

  @override
  State<RevenueBarChartAnalytics> createState() =>
      _RevenueBarChartAnalyticsState();
}

class _RevenueBarChartAnalyticsState extends State<RevenueBarChartAnalytics> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return const SizedBox(
        height: 250,
        child: Center(
          child: Text('No data', style: TextStyle(color: Color(0xFF9E9E9E))),
        ),
      );
    }

    final maxRevenue =
        widget.data.map((d) => d.revenue).reduce((a, b) => a > b ? a : b);
    final maxY = (maxRevenue / 1000).ceilToDouble() * 1.15;

    return SizedBox(
      height: 260,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY,
          minY: 0,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: maxY / 4,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.white.withValues(alpha: 0.05),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 44,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= widget.data.length) {
                    return const SizedBox.shrink();
                  }
                  final name = widget.data[idx].eventName;
                  final display =
                      name.length > 10 ? '${name.substring(0, 9)}…' : name;
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      display,
                      style: TextStyle(
                        color: idx == _touchedIndex
                            ? Colors.white
                            : const Color(0xFF9E9E9E),
                        fontSize: 10,
                        fontWeight: idx == _touchedIndex
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: maxY / 4,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.toInt()}k',
                    style: const TextStyle(
                        color: Color(0xFF9E9E9E), fontSize: 10),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            touchCallback: (event, response) {
              setState(() {
                if (!event.isInterestedForInteractions ||
                    response == null ||
                    response.spot == null) {
                  _touchedIndex = -1;
                  return;
                }
                _touchedIndex = response.spot!.touchedBarGroupIndex;
              });
            },
            touchTooltipData: BarTouchTooltipData(
              tooltipRoundedRadius: 12,
              tooltipPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              tooltipBgColor:
                  const Color(0xFF1A1A1A).withValues(alpha: 0.95),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final d = widget.data[group.x.toInt()];
                return BarTooltipItem(
                  '${d.eventName}\n'
                  '৳${NumberFormat('#,###').format(d.revenue.toInt())}\n'
                  '${d.ticketsSold} tickets',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    height: 1.5,
                  ),
                );
              },
            ),
          ),
          barGroups: widget.data.asMap().entries.map((entry) {
            final i = entry.key;
            final d = entry.value;
            final isTouched = i == _touchedIndex;
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: d.revenue / 1000,
                  width: isTouched ? 22 : 18,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(6)),
                  gradient: LinearGradient(
                    colors: [d.color, d.color.withValues(alpha: 0.6)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  backDrawRodData: BackgroundBarChartRodData(
                    show: true,
                    toY: maxY,
                    color: Colors.white.withValues(alpha: 0.03),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
