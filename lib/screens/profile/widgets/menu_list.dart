import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../theme/app_theme.dart';
import '../../wallet/wallet_screen.dart';
import '../../payment_methods/payment_methods_screen.dart';
import '../../notifications/notifications_screen.dart';
import '../../favorites/favorites_screen.dart';

class MenuList extends StatelessWidget {
  const MenuList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: AppDecoration.glassCard(),
      child: Column(
        children: [
          _buildMenuItem(
            context,
            Icons.account_balance_wallet_outlined,
            "My Wallet",
            0,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WalletScreen()),
            ),
            showDivider: true,
          ),
          _buildMenuItem(
            context,
            Icons.payment_outlined,
            "Payment Methods",
            1,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PaymentMethodsScreen(),
              ),
            ),
            showDivider: true,
          ),
          _buildMenuItem(
            context,
            Icons.notifications_outlined,
            "Notifications",
            2,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotificationsScreen(),
              ),
            ),
            showDivider: true,
          ),
          _buildMenuItem(
            context,
            Icons.favorite_border,
            "Favorites",
            3,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritesScreen()),
            ),
            showDivider: false,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    int index, {
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
              leading: Icon(icon, color: AppColors.textGrey, size: 22),
              title: Text(title, style: AppTypography.subtitle(size: 15)),
              trailing: const Icon(
                Icons.chevron_right,
                color: AppColors.textGrey,
                size: 18,
              ),
              onTap: () {
                HapticFeedback.lightImpact();
                onTap();
              },
            )
            .animate(delay: (600 + index * 50).ms)
            .fadeIn(duration: 300.ms)
            .slideX(begin: 0.1, end: 0),
        if (showDivider)
          Divider(
            color: Colors.white.withValues(alpha: 0.05),
            height: 1,
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }
}
