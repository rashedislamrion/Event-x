import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../theme/app_theme.dart';
import '../../../providers/user_provider.dart';
import '../../nid_verification/nid_verification_screen.dart';
import '../../wallet/wallet_screen.dart';
import '../../payment_methods/payment_methods_screen.dart';
import '../../notifications/notifications_screen.dart';
import '../../favorites/favorites_screen.dart';
import '../../social/friend_sync_settings_screen.dart';

class MenuList extends StatefulWidget {
  const MenuList({super.key});

  @override
  State<MenuList> createState() => _MenuListState();
}

class _MenuListState extends State<MenuList> {
  bool _whatsappEnabled = true;

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;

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
            Icons.verified_user_outlined,
            "NID Verification",
            2,
            subtitle: user?.isNIDVerified == true ? 'Verified' : 'Unverified',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NIDVerificationScreen(),
              ),
            ),
            showDivider: true,
            badge: user != null && !user.isNIDVerified 
                ? Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9800),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Required',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : null,
          ),
          _buildMenuItem(
            context,
            Icons.notifications_outlined,
            "Notifications",
            3,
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
            4,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritesScreen()),
            ),
            showDivider: true,
          ),
          // WhatsApp Delivery toggle
          _buildWhatsAppToggle(context, 5),
          Divider(
            color: Colors.white.withValues(alpha: 0.05),
            height: 1,
            indent: 16,
            endIndent: 16,
          ),
          _buildMenuItem(
            context,
            Icons.people_alt_outlined,
            "Friend Sync",
            6,
            subtitle: 'Manage social features',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FriendSyncSettingsScreen(),
              ),
            ),
            showDivider: false,
          ),
        ],
      ),
    );
  }

  Widget _buildWhatsAppToggle(BuildContext context, int index) {
    return ListTile(
      leading: Icon(
        Icons.chat_rounded,
        color: _whatsappEnabled
            ? const Color(0xFF25D366)
            : AppColors.textGrey,
        size: 22,
      ),
      title: Text("WhatsApp Delivery", style: AppTypography.subtitle(size: 15)),
      subtitle: Text(
        _whatsappEnabled
            ? 'Tickets sent via WhatsApp'
            : 'Tap to enable',
        style: AppTypography.label(color: AppColors.textGrey, size: 12),
      ),
      trailing: Switch(
        value: _whatsappEnabled,
        onChanged: (value) {
          HapticFeedback.lightImpact();
          setState(() => _whatsappEnabled = value);
        },
        activeTrackColor: const Color(0xFF25D366).withValues(alpha: 0.4),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color(0xFF25D366);
          }
          return Colors.white.withValues(alpha: 0.6);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color(0xFF25D366).withValues(alpha: 0.25);
          }
          return Colors.white.withValues(alpha: 0.1);
        }),
      ),
    )
        .animate(delay: (600 + index * 50).ms)
        .fadeIn(duration: 300.ms)
        .slideX(begin: 0.1, end: 0);
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    int index, {
    required VoidCallback onTap,
    bool showDivider = true,
    String? subtitle,
    Widget? badge,
  }) {
    return Column(
      children: [
        ListTile(
              leading: Icon(icon, color: AppColors.textGrey, size: 22),
              title: Text(title, style: AppTypography.subtitle(size: 15)),
              subtitle: subtitle != null
                  ? Text(subtitle, style: AppTypography.label(color: AppColors.textGrey, size: 12))
                  : null,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (badge != null) ...[badge, const SizedBox(width: 8)],
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textGrey,
                    size: 18,
                  ),
                ],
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
