import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/analytics_model.dart';
import 'widgets/sales_velocity_chart.dart';
import 'widgets/ticket_distribution_chart.dart';
import 'widgets/revenue_bar_chart_analytics.dart';
import 'widgets/check_in_funnel_chart.dart';

/// Full analytics dashboard with interactive charts and date range filtering.
class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  // ─── Date range ──────────────────────────────────────────
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 7));
  DateTime _endDate = DateTime.now();
  String _selectedRange = '7D';

  // ─── Chart data ──────────────────────────────────────────
  List<SalesDataPoint> _salesData = [];
  List<TicketTypeData> _ticketDistribution = [];
  List<EventRevenueData> _eventRevenue = [];
  List<CheckInFunnelData> _checkInFunnel = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final days = _endDate.difference(_startDate).inDays.clamp(1, 90);
    setState(() {
      _salesData = MockAnalyticsData.generateSalesVelocity(days: days);
      _ticketDistribution = MockAnalyticsData.generateTicketDistribution();
      _eventRevenue = MockAnalyticsData.generateEventRevenue();
      _checkInFunnel = MockAnalyticsData.generateCheckInFunnel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateChips(),
            const SizedBox(height: 16),
            _buildDateRangeDisplay(),
            const SizedBox(height: 20),
            _buildSummaryRow(),
            const SizedBox(height: 24),
            _buildChartCard(
              title: 'Sales Velocity',
              subtitle: 'Tickets sold per day',
              icon: Icons.trending_up_rounded,
              color: const Color(0xFF2979FF),
              child: SalesVelocityChart(data: _salesData),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 20),
            _buildChartCard(
              title: 'Ticket Distribution',
              subtitle: 'By ticket type',
              icon: Icons.pie_chart_rounded,
              color: const Color(0xFF4CAF50),
              child: TicketDistributionChart(data: _ticketDistribution),
            ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideY(begin: 0.1),
            const SizedBox(height: 20),
            _buildChartCard(
              title: 'Revenue by Event',
              subtitle: 'Top 5 events',
              icon: Icons.bar_chart_rounded,
              color: const Color(0xFFFF9800),
              child: RevenueBarChartAnalytics(data: _eventRevenue),
            ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.1),
            const SizedBox(height: 20),
            _buildChartCard(
              title: 'Check-in Funnel',
              subtitle: 'Conversion rates',
              icon: Icons.filter_alt_rounded,
              color: const Color(0xFFE91E63),
              child: CheckInFunnelChart(data: _checkInFunnel),
            ).animate().fadeIn(duration: 400.ms, delay: 300.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0A0A0A),
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
      ),
      title: const Text(
        'Analytics',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.date_range_rounded, color: Colors.white),
          onPressed: _showDateRangePicker,
        ),
      ],
    );
  }

  // ─── Date range chips ────────────────────────────────────
  Widget _buildDateChips() {
    final ranges = ['7D', '14D', '30D', 'Custom'];
    return Row(
      children: ranges.map((r) {
        final isSelected = _selectedRange == r;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => _onRangeChipTap(r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFF2979FF), Color(0xFF1565C0)])
                    : null,
                color: isSelected ? null : const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF2979FF)
                      : Colors.white.withValues(alpha: 0.08),
                ),
              ),
              child: Text(
                r,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF9E9E9E),
                  fontSize: 13,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _onRangeChipTap(String range) {
    final now = DateTime.now();
    setState(() {
      _selectedRange = range;
      switch (range) {
        case '7D':
          _startDate = now.subtract(const Duration(days: 7));
          _endDate = now;
          break;
        case '14D':
          _startDate = now.subtract(const Duration(days: 14));
          _endDate = now;
          break;
        case '30D':
          _startDate = now.subtract(const Duration(days: 30));
          _endDate = now;
          break;
        case 'Custom':
          _showDateRangePicker();
          return;
      }
    });
    _loadData();
  }

  Widget _buildDateRangeDisplay() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today_rounded,
              color: Color(0xFF2979FF), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '${DateFormat('MMM dd').format(_startDate)} – '
              '${DateFormat('MMM dd, yyyy').format(_endDate)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: _showDateRangePicker,
            child: const Icon(Icons.edit_calendar_rounded,
                color: Color(0xFF9E9E9E), size: 18),
          ),
        ],
      ),
    );
  }

  // ─── Summary KPIs ────────────────────────────────────────
  Widget _buildSummaryRow() {
    final totalTickets =
        _salesData.fold<int>(0, (sum, d) => sum + d.ticketsSold);
    final totalRevenue =
        _salesData.fold<double>(0, (sum, d) => sum + d.revenue);
    final avgPerDay =
        _salesData.isEmpty ? 0 : totalTickets ~/ _salesData.length;

    return Row(
      children: [
        _buildKPI('Total Tickets', '$totalTickets', const Color(0xFF2979FF)),
        const SizedBox(width: 10),
        _buildKPI(
          'Revenue',
          '৳${NumberFormat.compact().format(totalRevenue)}',
          const Color(0xFF4CAF50),
        ),
        const SizedBox(width: 10),
        _buildKPI('Avg/Day', '$avgPerDay', const Color(0xFFFF9800)),
      ],
    );
  }

  Widget _buildKPI(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Glassmorphism chart card ─────────────────────────────
  Widget _buildChartCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Color(0xFF9E9E9E),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              child,
            ],
          ),
        ),
      ),
    );
  }

  // ─── Date range picker ────────────────────────────────────
  void _showDateRangePicker() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
      initialDateRange:
          DateTimeRange(start: _startDate, end: _endDate),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF2979FF),
              surface: Color(0xFF1A1A1A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
        _selectedRange = 'Custom';
      });
      _loadData();
    }
  }
}
