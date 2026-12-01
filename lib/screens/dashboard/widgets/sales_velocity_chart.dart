import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../../models/analytics_model.dart';

/// Interactive line chart showing ticket sales over time.
class SalesVelocityChart extends StatefulWidget {
  final List<SalesDataPoint> data;

  const SalesVelocityChart({super.key, required this.data});

  @override
  State<SalesVelocityChart> createState() => _SalesVelocityChartState();
}

class _SalesVelocityChartState extends State<SalesVelocityChart> {
  int? _touchedIndex;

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

    final maxY = widget.data
            .map((d) => d.ticketsSold)
            .reduce((a, b) => a > b ? a : b)
            .toDouble() *
        1.2;

    return SizedBox(
      height: 250,
      child: LineChart(
        LineChartData(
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
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= widget.data.length) {
                    return const SizedBox.shrink();
                  }
                  // Show every-other label if > 7 days
                  if (widget.data.length > 7 && idx % 2 != 0) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      DateFormat('MMM d').format(widget.data[idx].date),
                      style: const TextStyle(
                        color: Color(0xFF9E9E9E),
                        fontSize: 10,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 36,
                interval: maxY / 4,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 10,
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: (widget.data.length - 1).toDouble(),
          minY: 0,
          maxY: maxY,
          lineBarsData: [
            LineChartBarData(
              spots: widget.data.asMap().entries.map((e) {
                return FlSpot(
                    e.key.toDouble(), e.value.ticketsSold.toDouble());
              }).toList(),
              isCurved: true,
              curveSmoothness: 0.35,
              gradient: const LinearGradient(
                colors: [Color(0xFF2979FF), Color(0xFF00BCD4)],
              ),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  final isTouched = index == _touchedIndex;
                  return FlDotCirclePainter(
                    radius: isTouched ? 6 : 3,
                    color: isTouched
                        ? const Color(0xFF00BCD4)
                        : const Color(0xFF2979FF),
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2979FF).withValues(alpha: 0.25),
                    const Color(0xFF2979FF).withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchCallback: (event, response) {
              setState(() {
                if (response?.lineBarSpots != null &&
                    response!.lineBarSpots!.isNotEmpty) {
                  _touchedIndex = response.lineBarSpots!.first.x.toInt();
                } else {
                  _touchedIndex = null;
                }
              });
            },
            touchTooltipData: LineTouchTooltipData(
              tooltipRoundedRadius: 12,
              tooltipPadding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 10),
              tooltipBgColor:
                  const Color(0xFF1A1A1A).withValues(alpha: 0.95),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  final dp = widget.data[spot.x.toInt()];
                  return LineTooltipItem(
                    '${DateFormat('MMM d').format(dp.date)}\n'
                    '${dp.ticketsSold} tickets\n'
                    '৳${NumberFormat('#,###').format(dp.revenue.toInt())}',
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    );
  }
}
