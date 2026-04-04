import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/ticket_model.dart';
import '../../models/profile_models.dart';
import 'widgets/friend_card.dart';
import 'widgets/recipient_input.dart';

class TransferTicketScreen extends StatefulWidget {
  final Ticket ticket;

  const TransferTicketScreen({super.key, required this.ticket});

  @override
  State<TransferTicketScreen> createState() => _TransferTicketScreenState();
}

class _TransferTicketScreenState extends State<TransferTicketScreen> {
  final TextEditingController _recipientController = TextEditingController();
  final List<Friend> _suggestedFriends = [
    Friend(
      id: '1',
      name: 'Tanvir Ahmed',
      username: '@tanvir_rocks',
      isSelected: true,
    ),
    Friend(id: '2', name: 'Sarah Rahman', username: '@sarah_rhmn'),
    Friend(id: '3', name: 'Rafiq Hasan', username: '@rafiq_bd'),
    Friend(id: '4', name: 'Nadia Khan', username: '@nadia_k'),
  ];

  Friend? _selectedFriend;

  @override
  void initState() {
    super.initState();
    _selectedFriend = _suggestedFriends.firstWhere((f) => f.isSelected);
  }

  void _selectFriend(String id) {
    setState(() {
      for (var f in _suggestedFriends) {
        f.isSelected = f.id == id;
        if (f.isSelected) {
          _selectedFriend = f;
          _recipientController.text = f.name;
        }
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
                      _buildEventInfoCard(),
                      const SizedBox(height: 32),
                      RecipientInput(
                        controller: _recipientController,
                        onChanged: (val) {
                          setState(() {
                            // Clear friend selection if user types manually
                            if (val.isEmpty ||
                                (_selectedFriend != null &&
                                    val != _selectedFriend!.name)) {
                              for (var f in _suggestedFriends) {
                                f.isSelected = false;
                              }
                              _selectedFriend = null;
                            }
                          });
                        },
                      ),
                      const SizedBox(height: 32),
                      _buildSectionHeader("SUGGESTED FRIENDS"),
                      ..._suggestedFriends.map(
                        (friend) => FriendCard(
                          friend: friend,
                          onTap: () => _selectFriend(friend.id),
                        ),
                      ),
                      const SizedBox(height: 100), // Space for button
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: _buildTransferButton(context),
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
          Text("Transfer Ticket", style: AppTypography.title(size: 22)),
        ],
      ),
    );
  }

  Widget _buildEventInfoCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(widget.ticket.event.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.ticket.event.title,
                  style: AppTypography.subtitle(size: 16, color: Colors.white),
                ),
                Text(
                  "VIP Access • 1 Ticket",
                  style: AppTypography.label(
                    color: AppColors.textGrey,
                    size: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: AppTypography.label(
          color: const Color(0xFF757575),
          size: 12,
        ).copyWith(letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildTransferButton(BuildContext context) {
    final bool isEnabled = _recipientController.text.isNotEmpty;
    final String targetName =
        _selectedFriend?.name ?? _recipientController.text;

    return GestureDetector(
      onTap: isEnabled
          ? () => _showConfirmationDialog(context, targetName)
          : null,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: isEnabled
              ? const LinearGradient(
                  colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
                )
              : null,
          color: isEnabled ? null : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24), // For centering text
              Text(
                isEnabled ? "Transfer to $targetName" : "Select Recipient",
                style: AppTypography.subtitle(
                  size: 17,
                  color: isEnabled ? Colors.white : Colors.grey.shade500,
                ),
              ),
              Icon(
                Icons.arrow_forward,
                color: isEnabled ? Colors.white : Colors.grey.shade500,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardGrey,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Transfer Ticket", style: AppTypography.title(size: 20)),
        content: Text(
          "Transfer ticket to $name?",
          style: AppTypography.body(color: AppColors.textGrey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: AppTypography.label(color: AppColors.textGrey, size: 14),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              _handleTransferSuccess();
            },
            child: Text(
              "Confirm",
              style: AppTypography.label(color: Colors.orange, size: 14),
            ),
          ),
        ],
      ),
    );
  }

  void _handleTransferSuccess() {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (!context.mounted) return;
      navigator.pop(); // Close loading

      messenger.showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 8),
              Text("Ticket transferred successfully!"),
            ],
          ),
          backgroundColor: AppColors.cardGrey,
        ),
      );

      navigator.pop(); // Go back to Tickets screen
    });
  }
}
