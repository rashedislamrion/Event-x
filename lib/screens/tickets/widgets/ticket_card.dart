import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../theme/app_theme.dart';
import '../../../models/ticket_model.dart';
import '../../ticket_details/ticket_details_screen.dart';
import '../../transfer_ticket/transfer_ticket_screen.dart';
import 'package:intl/intl.dart';

class TicketCard extends StatefulWidget {
  final TicketModel ticket;

  const TicketCard({super.key, required this.ticket});

  @override
  State<TicketCard> createState() => _TicketCardState();
}

class _TicketCardState extends State<TicketCard> {
  bool _isViewPressed = false;
  bool _isTransferPressed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: AppDecoration.glassCard(),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Section
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Badge
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.ticket.eventDate.day.toString(),
                            style: AppTypography.title(
                              size: 20,
                            ).copyWith(height: 1.0),
                          ),
                          Text(
                            DateFormat(
                              'MMM',
                            ).format(widget.ticket.eventDate).toUpperCase(),
                            style: AppTypography.label(
                              color: AppColors.primaryBlue,
                              size: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Event Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.ticket.event.title,
                            style: AppTypography.subtitle(size: 18),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: AppColors.textGrey,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                widget.ticket.venue,
                                style: AppTypography.body(
                                  color: AppColors.textGrey,
                                  size: 13,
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

              // Dashed Divider with Notches
              Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    children: [
                      const _TicketNotch(isLeft: true),
                      Expanded(
                        child: CustomPaint(
                          size: const Size(double.infinity, 1),
                          painter: DashedLinePainter(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                      ),
                      const _TicketNotch(isLeft: false),
                    ],
                  ),
                ],
              ),

              // Bottom Section
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 140,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            image: DecorationImage(
                              image: NetworkImage(widget.ticket.event.imageUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: AppDecoration.blueGlow,
                            ),
                            child: Text(
                              "${widget.ticket.quantity} Tickets",
                              style: AppTypography.label(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTapDown: (_) {
                              setState(() => _isViewPressed = true);
                              HapticFeedback.lightImpact();
                            },
                            onTapUp: (_) =>
                                setState(() => _isViewPressed = false),
                            onTapCancel: () =>
                                setState(() => _isViewPressed = false),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TicketDetailsScreen(
                                    ticket: widget.ticket,
                                  ),
                                ),
                              );
                            },
                            child: AnimatedScale(
                              scale: _isViewPressed ? 0.96 : 1.0,
                              duration: const Duration(milliseconds: 100),
                              child: Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: AppDecoration.blueGlow,
                                ),
                                child: Center(
                                  child: Text(
                                    "View Ticket",
                                    style: AppTypography.subtitle(size: 15),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTapDown: (_) {
                              setState(() => _isTransferPressed = true);
                              HapticFeedback.lightImpact();
                            },
                            onTapUp: (_) =>
                                setState(() => _isTransferPressed = false),
                            onTapCancel: () =>
                                setState(() => _isTransferPressed = false),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TransferTicketScreen(
                                    ticket: widget.ticket,
                                  ),
                                ),
                              );
                            },
                            child: AnimatedScale(
                              scale: _isTransferPressed ? 0.96 : 1.0,
                              duration: const Duration(milliseconds: 100),
                              child: Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.primaryBlue,
                                    width: 1.5,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "Transfer",
                                    style: AppTypography.subtitle(
                                      size: 15,
                                    ).copyWith(color: AppColors.primaryBlue),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TicketNotch extends StatelessWidget {
  final bool isLeft;
  const _TicketNotch({required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: AppColors.backgroundStart,
        borderRadius: BorderRadius.only(
          topRight: isLeft ? const Radius.circular(10) : Radius.zero,
          bottomRight: isLeft ? const Radius.circular(10) : Radius.zero,
          topLeft: !isLeft ? const Radius.circular(10) : Radius.zero,
          bottomLeft: !isLeft ? const Radius.circular(10) : Radius.zero,
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 5, dashSpace = 3, startX = 0;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
