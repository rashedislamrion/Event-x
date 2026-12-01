import 'package:flutter/material.dart';
import 'widgets/chart_widget.dart';

class TicketSalesScreen extends StatelessWidget {
  const TicketSalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
        ),
        title: const Text(
          'Ticket Sales',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.file_download_outlined,
                    color: Color(0xFF2979FF), size: 16),
                SizedBox(width: 6),
                Text(
                  'Export',
                  style: TextStyle(
                    color: Color(0xFF2979FF),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards
            _buildSummaryRow(),
            const SizedBox(height: 24),

            // Sales trend chart
            const SalesLineChart(),
            const SizedBox(height: 24),

            // Ticket type distribution
            const TicketTypePieChart(),
            const SizedBox(height: 24),

            // Recent transactions
            _buildRecentTransactions(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow() {
    return Row(
      children: [
        Expanded(child: _buildSummaryCard('Today', '24', '+12%', true)),
        const SizedBox(width: 12),
        Expanded(child: _buildSummaryCard('This Week', '156', '+8%', true)),
        const SizedBox(width: 12),
        Expanded(child: _buildSummaryCard('This Month', '1.2k', '+23%', true)),
      ],
    );
  }

  Widget _buildSummaryCard(
      String label, String value, String trend, bool isPositive) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: (isPositive
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFFE91E63))
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              trend,
              style: TextStyle(
                color: isPositive
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFFE91E63),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTransactions() {
    final transactions = [
      {
        'buyer': 'Ayan Ahmed',
        'event': 'Dhaka Music Fest',
        'type': 'VIP',
        'amount': '৳2,500',
        'time': '2 min ago',
      },
      {
        'buyer': 'Fatima Khan',
        'event': 'Tech Summit',
        'type': 'Regular',
        'amount': '৳800',
        'time': '15 min ago',
      },
      {
        'buyer': 'Rafiq Islam',
        'event': 'Dhaka Music Fest',
        'type': 'Regular',
        'amount': '৳1,200',
        'time': '32 min ago',
      },
      {
        'buyer': 'Nusrat Jahan',
        'event': 'Food Fair',
        'type': 'VVIP',
        'amount': '৳3,500',
        'time': '1 hr ago',
      },
      {
        'buyer': 'Mehedi Hasan',
        'event': 'Tech Summit',
        'type': 'VIP',
        'amount': '৳1,500',
        'time': '2 hr ago',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Transactions',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        ...transactions.map((t) => _buildTransactionItem(t)),
      ],
    );
  }

  Widget _buildTransactionItem(Map<String, String> transaction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF2979FF).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                transaction['buyer']![0],
                style: const TextStyle(
                  color: Color(0xFF2979FF),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction['buyer']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${transaction['event']} • ${transaction['type']}',
                  style: const TextStyle(
                    color: Color(0xFF9E9E9E),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction['amount']!,
                style: const TextStyle(
                  color: Color(0xFF4CAF50),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                transaction['time']!,
                style: const TextStyle(
                  color: Color(0xFF9E9E9E),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
