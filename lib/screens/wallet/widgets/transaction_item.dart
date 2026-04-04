import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d, hh:mm a');
    final isToday = DateTime.now().day == transaction.date.day;
    final dateString = isToday
        ? "Today, ${DateFormat('hh:mm a').format(transaction.date)}"
        : dateFormat.format(transaction.date);

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _getIconBgColor().withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(child: _getIcon()),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: AppTypography.subtitle(size: 15),
                ),
                Text(
                  dateString,
                  style: AppTypography.label(
                    color: AppColors.textGrey,
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "${transaction.isCredit ? '+' : '-'} ${transaction.amount.toStringAsFixed(transaction.amount % 1 == 0 ? 0 : 2)}",
            style: AppTypography.subtitle(
              size: 16,
              color: transaction.isCredit ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Color _getIconBgColor() {
    if (transaction.isCredit) return Colors.green;
    return Colors.blue; // Default for events/purchases
  }

  Widget _getIcon() {
    if (transaction.isCredit) {
      return const Icon(
        Icons.account_balance_wallet,
        color: Colors.green,
        size: 20,
      );
    }
    if (transaction.title.contains("Coke") ||
        transaction.title.contains("Concert")) {
      return const Icon(Icons.event, color: Colors.blue, size: 20);
    }
    if (transaction.title.contains("Snacks")) {
      return const Icon(Icons.fastfood, color: Colors.orange, size: 20);
    }
    return const Icon(Icons.payment, color: Colors.blue, size: 20);
  }
}
