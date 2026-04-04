import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';

class PaymentCard extends StatelessWidget {
  final PaymentMethod paymentMethod;
  final VoidCallback onTap;

  const PaymentCard({
    super.key,
    required this.paymentMethod,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 70,
        decoration: BoxDecoration(
          color: AppColors.cardGrey,
          borderRadius: BorderRadius.circular(12),
          border: paymentMethod.isSelected
              ? Border.all(color: Colors.orange, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getBrandColor(paymentMethod.name).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(child: _getBrandIcon(paymentMethod)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paymentMethod.name,
                    style: AppTypography.subtitle(size: 16),
                  ),
                  Text(
                    paymentMethod.maskedNumber,
                    style: AppTypography.label(
                      color: AppColors.textGrey,
                      size: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (paymentMethod.expiryDate != null)
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  paymentMethod.expiryDate!,
                  style: AppTypography.label(color: AppColors.textGrey),
                ),
              ),
            _CustomRadio(isSelected: paymentMethod.isSelected),
          ],
        ),
      ),
    );
  }

  Color _getBrandColor(String name) {
    switch (name.toLowerCase()) {
      case 'bkash':
        return Colors.pink;
      case 'nagad':
        return Colors.orange;
      case 'visa':
        return Colors.blue;
      case 'mastercard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _getBrandIcon(PaymentMethod method) {
    // Using Icons as placeholders for logos
    switch (method.name.toLowerCase()) {
      case 'bkash':
      case 'nagad':
        return Icon(Icons.wallet, color: _getBrandColor(method.name), size: 24);
      case 'visa':
        return Icon(Icons.credit_card, color: Colors.blue, size: 24);
      case 'mastercard':
        return Icon(Icons.credit_card, color: Colors.orange, size: 24);
      default:
        return Icon(Icons.payment, color: Colors.white, size: 24);
    }
  }
}

class _CustomRadio extends StatelessWidget {
  final bool isSelected;

  const _CustomRadio({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? Colors.orange : AppColors.textGrey,
          width: 2,
        ),
      ),
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isSelected ? 12 : 0,
          height: isSelected ? 12 : 0,
          decoration: const BoxDecoration(
            color: Colors.orange,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
