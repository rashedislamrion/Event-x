import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/ticket_model.dart';
import 'widgets/ticket_card.dart';
import '../transfer_ticket/transfer_ticket_screen.dart';
import '../tickets/list_for_resale_screen.dart';
import '../tickets/enhanced_qr_screen.dart';

class TicketDetailsScreen extends StatelessWidget {
  final Ticket ticket;

  const TicketDetailsScreen({super.key, required this.ticket});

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
                child: RefreshIndicator(
                  onRefresh: () async {
                    // Refresh status logic
                    return Future.delayed(const Duration(seconds: 1));
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        TicketCardDetail(ticket: ticket),
                        const SizedBox(
                          height: 160,
                        ), // Space for fixed bottom buttons
                      ],
                    ),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                // Transfer Button
                Expanded(
                  flex: 45,
                  child: _buildActionButton(
                    context,
                    icon: Icons.send,
                    label: "Transfer",
                    isOutline: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TransferTicketScreen(ticket: ticket),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // QR Button
                Expanded(
                  flex: 55,
                  child: _buildActionButton(
                    context,
                    icon: Icons.qr_code,
                    label: "View QR",
                    isGradient: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EnhancedQRScreen(
                            ticketId: ticket.ticketId,
                            eventName: ticket.event.title,
                            seatNumber: ticket.seats,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Resale Button
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.currency_exchange,
                    label: "List for Resale",
                    isOutline: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ListForResaleScreen(
                            ticketId: ticket.ticketId,
                            eventName: ticket.event.title,
                            originalPrice: ticket.event.price.toDouble(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              Row(
                children: [
                  _buildIconButton(Icons.download_outlined, () {}),
                  const SizedBox(width: 8),
                  _buildIconButton(Icons.share_outlined, () {}),
                ],
              ),
            ],
          ),
          Text("My Ticket", style: AppTypography.title(size: 22)),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.cardGrey,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isOutline = false,
    bool isGradient = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: isOutline ? const Color(0xFF1A1A1A) : null,
          gradient: isGradient
              ? const LinearGradient(
                  colors: [Color(0xFF00BCD4), Color(0xFF00ACC1)],
                )
              : null,
          borderRadius: BorderRadius.circular(12),
          border: isOutline
              ? Border.all(color: const Color(0xFF424242), width: 2)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTypography.subtitle(size: 15).copyWith(
                fontWeight: isGradient ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
