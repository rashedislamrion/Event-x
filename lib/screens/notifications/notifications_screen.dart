import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';
import 'widgets/notification_card.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: 'n1',
      title: 'Ticket Ready',
      message: 'Your tickets for Coke Studio Live are ready!',
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      iconType: 'ticket',
      isRead: false,
    ),
    NotificationItem(
      id: 'n2',
      title: 'Social Update',
      message: 'Sadia and 3 friends are interested in Naveed\'s Comedy Club',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      iconType: 'social',
      isRead: false,
    ),
    NotificationItem(
      id: 'n3',
      title: 'Reminder',
      message: 'Reminder: Arijit 25 Years is tomorrow at 6:00 PM at ICCB',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      iconType: 'reminder',
      isRead: true,
    ),
    NotificationItem(
      id: 'n4',
      title: 'Payment Success',
      message: 'Payment successful: ৳1,500 for Army Stadium Concert',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 5)),
      iconType: 'payment',
      isRead: true,
    ),
    NotificationItem(
      id: 'n5',
      title: 'Ticket Purchase',
      message: 'Raihan used your code to get 2 tickets for Dhaka Rock Fest',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      iconType: 'ticket',
      isRead: true,
    ),
    NotificationItem(
      id: 'n6',
      title: 'Security',
      message: 'Your account security was successfully updated',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      iconType: 'security',
      isRead: true,
    ),
  ];

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == id);
      if (index != -1) {
        _notifications[index].isRead = true;
      }
    });
  }

  void _readAll() {
    setState(() {
      for (var n in _notifications) {
        n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final newNotifications = _notifications
        .where(
          (n) => n.timestamp.isAfter(
            DateTime.now().subtract(const Duration(hours: 24)),
          ),
        )
        .toList();
    final earlierNotifications = _notifications
        .where(
          (n) => n.timestamp.isBefore(
            DateTime.now().subtract(const Duration(hours: 24)),
          ),
        )
        .toList();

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
                      if (newNotifications.isNotEmpty) ...[
                        _buildSectionHeader("NEW"),
                        ...newNotifications.map(
                          (n) => NotificationCard(
                            notification: n,
                            onTap: () => _markAsRead(n.id),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      if (earlierNotifications.isNotEmpty) ...[
                        _buildSectionHeader("EARLIER"),
                        ...earlierNotifications.map(
                          (n) => NotificationCard(
                            notification: n,
                            onTap: () => _markAsRead(n.id),
                          ),
                        ),
                      ],
                      if (_notifications.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 100),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.notifications_off_outlined,
                                  size: 64,
                                  color: AppColors.textGrey.withValues(alpha: 0.5),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  "No notifications yet",
                                  style: AppTypography.subtitle(
                                    color: AppColors.textGrey,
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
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
              Text("Notifications", style: AppTypography.title(size: 22)),
            ],
          ),
          TextButton(
            onPressed: _readAll,
            child: Text(
              "Read all",
              style: AppTypography.label(
                color: AppColors.primaryBlue,
                size: 14,
              ),
            ),
          ),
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
        ).copyWith(letterSpacing: 2.0),
      ),
    );
  }
}
