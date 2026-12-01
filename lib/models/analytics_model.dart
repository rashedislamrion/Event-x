import 'package:flutter/material.dart';
import 'dart:math';

/// A single data-point for the sales velocity line chart.
class SalesDataPoint {
  final DateTime date;
  final int ticketsSold;
  final double revenue;

  const SalesDataPoint({
    required this.date,
    required this.ticketsSold,
    required this.revenue,
  });
}

/// One segment of the ticket-type pie chart.
class TicketTypeData {
  final String type;
  final int count;
  final double percentage;
  final Color color;

  const TicketTypeData({
    required this.type,
    required this.count,
    required this.percentage,
    required this.color,
  });
}

/// Revenue data for a single event (bar chart).
class EventRevenueData {
  final String eventName;
  final double revenue;
  final int ticketsSold;
  final Color color;

  const EventRevenueData({
    required this.eventName,
    required this.revenue,
    required this.ticketsSold,
    required this.color,
  });
}

/// One stage of the check-in funnel.
class CheckInFunnelData {
  final String stage;
  final int count;
  final double percentage;

  const CheckInFunnelData({
    required this.stage,
    required this.count,
    required this.percentage,
  });
}

// ─── Mock data generators ───────────────────────────────────────

class MockAnalyticsData {
  /// Generates [days] worth of sales velocity data with a seeded random.
  static List<SalesDataPoint> generateSalesVelocity({int days = 7}) {
    final random = Random(42);
    final now = DateTime.now();

    return List.generate(days, (index) {
      final date = now.subtract(Duration(days: days - index - 1));
      final ticketsSold = 50 + random.nextInt(150);
      final revenue = ticketsSold * (800 + random.nextInt(400)).toDouble();

      return SalesDataPoint(
        date: date,
        ticketsSold: ticketsSold,
        revenue: revenue,
      );
    });
  }

  /// Returns a fixed ticket-type distribution for the donut chart.
  static List<TicketTypeData> generateTicketDistribution() {
    return const [
      TicketTypeData(
        type: 'Regular',
        count: 450,
        percentage: 45,
        color: Color(0xFF4CAF50),
      ),
      TicketTypeData(
        type: 'Premium',
        count: 300,
        percentage: 30,
        color: Color(0xFF2979FF),
      ),
      TicketTypeData(
        type: 'VIP',
        count: 150,
        percentage: 15,
        color: Color(0xFFFF9800),
      ),
      TicketTypeData(
        type: 'Student',
        count: 100,
        percentage: 10,
        color: Color(0xFFE91E63),
      ),
    ];
  }

  /// Returns revenue data for the top-5 events.
  static List<EventRevenueData> generateEventRevenue() {
    return const [
      EventRevenueData(
        eventName: 'Dhaka Music Fest',
        revenue: 450000,
        ticketsSold: 500,
        color: Color(0xFF2979FF),
      ),
      EventRevenueData(
        eventName: 'Rock Concert',
        revenue: 380000,
        ticketsSold: 420,
        color: Color(0xFF4CAF50),
      ),
      EventRevenueData(
        eventName: 'Comedy Night',
        revenue: 280000,
        ticketsSold: 350,
        color: Color(0xFFFF9800),
      ),
      EventRevenueData(
        eventName: 'Jazz Evening',
        revenue: 220000,
        ticketsSold: 280,
        color: Color(0xFFE91E63),
      ),
      EventRevenueData(
        eventName: 'Sports Event',
        revenue: 180000,
        ticketsSold: 200,
        color: Color(0xFF9C27B0),
      ),
    ];
  }

  /// Returns check-in funnel data (100% → exit rate).
  static List<CheckInFunnelData> generateCheckInFunnel() {
    return const [
      CheckInFunnelData(stage: 'Tickets Sold', count: 1000, percentage: 100),
      CheckInFunnelData(stage: 'Arrived', count: 850, percentage: 85),
      CheckInFunnelData(stage: 'Checked In', count: 820, percentage: 82),
      CheckInFunnelData(stage: 'Attended Full', count: 780, percentage: 78),
    ];
  }
}
