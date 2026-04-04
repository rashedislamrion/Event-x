import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';

class FavoriteEventCard extends StatefulWidget {
  final FavoriteEvent event;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const FavoriteEventCard({
    super.key,
    required this.event,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  State<FavoriteEventCard> createState() => _FavoriteEventCardState();
}

class _FavoriteEventCardState extends State<FavoriteEventCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 50),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleFavoriteTap() {
    _controller.forward(from: 0.0);
    widget.onFavoriteToggle();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.event.isPast ? 0.6 : 1.0,
      child: Container(
        height: 120,
        margin: const EdgeInsets.symmetric(vertical: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.cardGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                // Image
                SizedBox(
                  width: 100,
                  height: 120,
                  child: CachedNetworkImage(
                    imageUrl: widget.event.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Container(color: Colors.grey.shade900),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade900,
                      child: const Icon(Icons.error),
                    ),
                  ),
                ),
                // Details
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            widget.event.isPast
                                ? "${widget.event.date.toUpperCase()} • ENDED"
                                : widget.event.date.toUpperCase(),
                            style: AppTypography.label(
                              color: Colors.orange,
                              size: 10,
                            ).copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.event.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.subtitle(
                            size: 16,
                            color: widget.event.isPast
                                ? Colors.grey
                                : Colors.white,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: AppColors.textGrey,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                widget.event.venue,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.label(
                                  color: AppColors.textGrey,
                                  size: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Favorite Toggle
            Positioned(
              top: 8,
              right: 8,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: IconButton(
                  onPressed: _handleFavoriteTap,
                  icon: Icon(
                    widget.event.isFavorited
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: widget.event.isFavorited ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
            // Tap Ripple Effect
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: widget.onTap),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
