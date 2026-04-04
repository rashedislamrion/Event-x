import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';
import 'widgets/balance_card.dart';
import 'widgets/transaction_item.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PaymentMethod> savedMethods = [
      PaymentMethod(
        id: '1',
        name: 'bKash Personal',
        maskedNumber: '017 *** **30',
        type: PaymentType.mobileWallet,
        iconAsset: 'bkash',
      ),
      PaymentMethod(
        id: '4',
        name: 'City Bank Visa',
        maskedNumber: '**** 4870',
        type: PaymentType.creditCard,
        iconAsset: 'visa',
      ),
    ];

    final List<Transaction> transactions = [
      Transaction(
        id: 't1',
        title: 'Coke Studio Live',
        date: DateTime.now(),
        amount: 2500,
        isCredit: false,
      ),
      Transaction(
        id: 't2',
        title: 'Points Top Up',
        date: DateTime.now().subtract(const Duration(hours: 16)),
        amount: 500,
        isCredit: true,
      ),
      Transaction(
        id: 't3',
        title: 'Snacks @ Arena',
        date: DateTime(2025, 10, 15, 18, 30),
        amount: 350,
        isCredit: false,
      ),
      Transaction(
        id: 't4',
        title: 'Chirkutt Concert',
        date: DateTime(2025, 12, 10, 8, 0),
        amount: 800,
        isCredit: false,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundStart,
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const BalanceCard(points: 2450),
                      const SizedBox(height: 32),
                      _buildSectionHeader("Payment Methods", showAdd: true),
                      const SizedBox(height: 8),
                      ...savedMethods.map(
                        (method) => _buildCompactPaymentCard(method),
                      ),
                      const SizedBox(height: 32),
                      _buildSectionHeader("Recent Activity", showAdd: false),
                      const SizedBox(height: 8),
                      ...transactions.map(
                        (t) => Column(
                          children: [
                            TransactionItem(transaction: t),
                            const Divider(
                              color: AppColors.dividerGrey,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.cardGrey,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Text("My Wallet", style: AppTypography.title(size: 22)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool showAdd = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.subtitle(size: 18)),
        if (showAdd)
          TextButton(
            onPressed: () {},
            child: Text(
              "Add New",
              style: AppTypography.label(
                color: AppColors.primaryBlue,
                size: 14,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCompactPaymentCard(PaymentMethod method) {
    return Container(
      height: 60,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _getBrandColor(method.name).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              method.type == PaymentType.mobileWallet
                  ? Icons.wallet
                  : Icons.credit_card,
              color: _getBrandColor(method.name),
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method.name,
                  style: AppTypography.body(size: 14, color: Colors.white),
                ),
                Text(
                  method.maskedNumber,
                  style: AppTypography.label(
                    color: AppColors.textGrey,
                    size: 11,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.textGrey, size: 20),
        ],
      ),
    );
  }

  Color _getBrandColor(String name) {
    if (name.toLowerCase().contains("bkash")) return Colors.pink;
    if (name.toLowerCase().contains("visa")) return Colors.blue;
    return Colors.grey;
  }
}
