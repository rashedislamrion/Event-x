import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import '../../../models/event_model.dart';
import '../../../theme/app_theme.dart';
import 'action_buttons.dart';
import 'comment_bottom_sheet.dart';
import 'share_bottom_sheet.dart';
import '../../event_details/event_details_screen.dart';

class EventCard extends StatefulWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _showComments() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CommentBottomSheet(),
    );
  }

  void _showShare() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ShareBottomSheet(
        title: widget.event.title,
        eventId: widget.event.id,
        content: "Join me for ${widget.event.title} at ${widget.event.venue}!",
      ),
    );
  }

  void _navigateToDetails() {
    HapticFeedback.selectionClick();
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            EventDetailsScreen(event: widget.event),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height,
      width: size.width,
      color: Colors.black,
      child: Stack(
        children: [
          // LAYER 1 - Background Image
          Positioned.fill(
            child: Hero(
              tag: 'event_image_${widget.event.id}',
              child: CachedNetworkImage(
                imageUrl: widget.event.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade900,
                                Colors.grey.shade800,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        )
                        .animate(onPlay: (controller) => controller.repeat())
                        .shimmer(duration: 1500.ms, color: Colors.white10),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.backgroundStart,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.event,
                          color: Colors.white24,
                          size: 64,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Preview not available",
                          style: AppTypography.body(color: Colors.white38),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Layer 1.5 - Transparent Tap Overlay
          Positioned.fill(
            child: GestureDetector(
              onTap: _navigateToDetails,
              child: Container(color: Colors.transparent),
            ),
          ),

          // LAYER 2 - Gradient Overlays
          // Bottom Gradient
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.0),
                      Colors.black.withValues(alpha: 0.4),
                      Colors.black.withValues(alpha: 0.85),
                      Colors.black,
                    ],
                    stops: const [0.0, 0.4, 0.6, 0.85, 1.0],
                  ),
                ),
              ),
            ),
          ),
          // Top Gradient for TopBar readability
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 150,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // LAYER 3 - RIGHT SIDE ACTION BUTTONS
          Positioned(
            right: 12,
            bottom: 120,
            child: ActionButtons(
              event: widget.event,
              onCommentPressed: _showComments,
              onSharePressed: _showShare,
            ),
          ),

          // LAYER 4 - BOTTOM LEFT EVENT INFO
          Positioned(
                left: 16,
                bottom: 90,
                right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Pulsing Date Badge
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF5722),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF5722).withValues(
                                  alpha: 0.3 * _pulseController.value,
                                ),
                                blurRadius: 15 * _pulseController.value,
                                spreadRadius: 2 * _pulseController.value,
                              ),
                            ],
                          ),
                          child: child,
                        );
                      },
                      child: Column(
                        children: [
                          Text(
                            widget.event.date,
                            style: AppTypography.title(
                              size: 18,
                            ).copyWith(height: 1.0),
                          ),
                          Text(
                            widget.event.month ?? '',
                            style: AppTypography.label(
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Event Title
                    Text(
                      widget.event.title,
                      style: AppTypography.title(
                        size: 26,
                      ).copyWith(height: 1.2),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),

                    // Venue Row
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.primaryBlue,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            widget.event.venue,
                            style: AppTypography.body(size: 13),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
              .animate()
              .fadeIn(duration: 500.ms, delay: 200.ms)
              .slideX(begin: -0.1, end: 0),

          // LAYER 5 - GET TICKETS BUTTON
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: GestureDetector(
              onTapDown: (_) {
                setState(() => _isPressed = true);
                HapticFeedback.lightImpact();
              },
              onTapUp: (_) => setState(() => _isPressed = false),
              onTapCancel: () => setState(() => _isPressed = false),
              onTap: _navigateToDetails,
              child: AnimatedScale(
                scale: _isPressed ? 0.96 : 1.0,
                duration: const Duration(milliseconds: 100),
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppDecoration.blueGlow,
                  ),
                  child: Center(
                    child: Text(
                      "Get Tickets • ৳${widget.event.price}",
                      style: AppTypography.subtitle(size: 16),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
