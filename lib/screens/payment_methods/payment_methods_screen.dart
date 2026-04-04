import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';
import 'widgets/payment_card.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final List<PaymentMethod> _mobileWallets = [
    PaymentMethod(
      id: '1',
      name: 'bKash',
      maskedNumber: '017 •••• 8921',
      type: PaymentType.mobileWallet,
      iconAsset: 'bkash',
      isSelected: true,
    ),
    PaymentMethod(
      id: '2',
      name: 'Nagad',
      maskedNumber: '018 •••• 3343',
      type: PaymentType.mobileWallet,
      iconAsset: 'nagad',
      isSelected: false,
    ),
  ];

  final List<PaymentMethod> _cards = [
    PaymentMethod(
      id: '3',
      name: 'Visa',
      maskedNumber: 'Visa ending in 4242',
      expiryDate: 'Expires 12/26',
      type: PaymentType.creditCard,
      iconAsset: 'visa',
      isSelected: false,
    ),
    PaymentMethod(
      id: '4',
      name: 'Mastercard',
      maskedNumber: 'Mastercard ending in 8890',
      expiryDate: 'Expires 08/24',
      type: PaymentType.creditCard,
      iconAsset: 'mastercard',
      isSelected: false,
    ),
  ];

  void _selectMethod(String id) {
    setState(() {
      for (var method in _mobileWallets) {
        method.isSelected = method.id == id;
      }
      for (var method in _cards) {
        method.isSelected = method.id == id;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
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
                      _buildSectionHeader("MOBILE WALLETS"),
                      ..._mobileWallets.map(
                        (method) => PaymentCard(
                          paymentMethod: method,
                          onTap: () => _selectMethod(method.id),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionHeader("CREDIT & DEBIT CARDS"),
                      ..._cards.map(
                        (method) => PaymentCard(
                          paymentMethod: method,
                          onTap: () => _selectMethod(method.id),
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildAddPaymentButton(),
                    ],
                  ),
                ),
              ),
              _buildConfirmButton(context),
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
          Text("Payment Methods", style: AppTypography.title(size: 22)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        title,
        style: AppTypography.label(
          color: const Color(0xFF757575),
          size: 12,
        ).copyWith(letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildAddPaymentButton() {
    return GestureDetector(
      onTap: () => _showAddPaymentBottomSheet(),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primaryBlue, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add, color: AppColors.primaryBlue),
            const SizedBox(width: 8),
            Text(
              "Add New Payment Method",
              style: AppTypography.body(color: AppColors.primaryBlue, size: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () {
          // Save and go back
          Navigator.pop(context);
        },
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              "Confirm Selection",
              style: AppTypography.subtitle(size: 16),
            ),
          ),
        ),
      ),
    );
  }

  void _showAddPaymentBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardGrey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        height: 300,
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textGrey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text("Add Payment Method", style: AppTypography.title(size: 20)),
            const SizedBox(height: 32),
            Text(
              "This would show an interface to add a new bKash/Nagad wallet or a Credit/Debit card.",
              textAlign: TextAlign.center,
              style: AppTypography.body(color: AppColors.textGrey),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Close",
                style: AppTypography.label(color: AppColors.primaryBlue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
