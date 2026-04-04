import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_theme.dart';
import '../../../models/ticket_model.dart';
import 'qr_code_widget.dart';

class TicketCardDetail extends StatelessWidget {
  final Ticket ticket;

  const TicketCardDetail({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A3A3A), Color(0xFF0D2626)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Perforated Edge Decoration (Simplified)
            Positioned(
              left: -10,
              top: 0,
              bottom: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  15,
                  (index) => Container(
                    width: 20,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundStart,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: -10,
              top: 0,
              bottom: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  15,
                  (index) => Container(
                    width: 20,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundStart,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Top Section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(
                              ticket.event.imageUrl,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ticket.event.title,
                              style: AppTypography.subtitle(size: 18),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: AppColors.textGrey,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    ticket.venue,
                                    style: AppTypography.label(
                                      color: AppColors.textGrey,
                                      size: 13,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Details Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailColumn(
                          "DATE",
                          ticket.event.date,
                          "7:45 PM",
                          isCyan: true,
                        ),
                      ),
                      Expanded(
                        child: _buildDetailColumn(
                          "ROW",
                          ticket.row,
                          "Seats ${ticket.seats}",
                          isCyan: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // QR Code Section
                  const QRCodeWidget(qrData: "WEE-8847-7447"),
                  const SizedBox(height: 20),

                  // Ticket Info below QR
                  Text(
                    "TICKET ID: ${ticket.ticketId}",
                    style: AppTypography.label(
                      color: AppColors.textGrey,
                      size: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.textGrey,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Show at entrance",
                        style: AppTypography.label(
                          color: AppColors.textGrey,
                          size: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailColumn(
    String label,
    String value,
    String subValue, {
    bool isCyan = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.label(
            color: AppColors.textGrey,
            size: 11,
          ).copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.body(
            size: 14,
          ).copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          subValue,
          style: AppTypography.label(
            color: isCyan ? const Color(0xFF00BCD4) : AppColors.textGrey,
            size: 13,
          ),
        ),
      ],
    );
  }
}
