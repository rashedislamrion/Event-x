import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../models/resale_ticket_model.dart';
import '../../../theme/app_theme.dart';

class ResaleTicketCard extends StatelessWidget {
  final ResaleTicket ticket;
  final VoidCallback onTap;

  const ResaleTicketCard({
    super.key,
    required this.ticket,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          ticket.eventName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          ticket.ticketType,
                          style: const TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Color(0xFF9E9E9E), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        ticket.eventDate,
                        style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.chair, color: Color(0xFF9E9E9E), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Seat ${ticket.seatNumber}',
                        style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: Color(0xFF2A2A2A)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Original: ৳',
                            style: TextStyle(color: Color(0xFF616161), fontSize: 10),
                          ),
                          Text(
                            '৳${ticket.originalPrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: Color(0xFF9E9E9E),
                              fontSize: 12,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Resale Price',
                            style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 10),
                          ),
                          Text(
                            '৳${ticket.resalePrice.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: AppColors.primaryBlue,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
