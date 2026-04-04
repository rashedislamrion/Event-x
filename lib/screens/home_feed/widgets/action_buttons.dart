import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../models/event_model.dart';
import '../../../theme/app_theme.dart';

class ActionButtons extends StatefulWidget {
  final Event event;
  final VoidCallback onCommentPressed;
  final VoidCallback onSharePressed;

  const ActionButtons({
    super.key,
    required this.event,
    required this.onCommentPressed,
    required this.onSharePressed,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  late bool isLiked;
  late int likeCount;
  bool _isCommentPressed = false;
  bool _isSharePressed = false;

  @override
  void initState() {
    super.initState();
    isLiked = widget.event.isLiked;
    likeCount = widget.event.likes;
  }

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      if (isLiked) {
        likeCount++;
      } else {
        likeCount--;
      }
      widget.event.isLiked = isLiked;
    });
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Like Button
        _buildActionButton(
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          label: _formatCount(likeCount),
          color: isLiked ? const Color(0xFFFF1744) : Colors.white,
          onTap: _toggleLike,
          animate: isLiked,
          showGlow: isLiked,
        ),
        const SizedBox(height: 24),

        // Comment Button
        _buildActionButton(
          icon: Icons.chat_bubble_outline,
          label: _formatCount(widget.event.comments),
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onCommentPressed();
          },
          isPressed: _isCommentPressed,
          onPressStateChanged: (pressed) =>
              setState(() => _isCommentPressed = pressed),
        ),
        const SizedBox(height: 24),

        // Share Button
        _buildActionButton(
          icon: Icons.share,
          label: "Share",
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onSharePressed();
          },
          isPressed: _isSharePressed,
          onPressStateChanged: (pressed) =>
              setState(() => _isSharePressed = pressed),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white,
    bool animate = false,
    bool showGlow = false,
    bool isPressed = false,
    ValueChanged<bool>? onPressStateChanged,
  }) {
    return GestureDetector(
      onTapDown: (_) => onPressStateChanged?.call(true),
      onTapUp: (_) => onPressStateChanged?.call(false),
      onTapCancel: () => onPressStateChanged?.call(false),
      onTap: onTap,
      child: AnimatedScale(
        scale: isPressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: showGlow
                    ? [
                        BoxShadow(
                          color: color.withValues(alpha: 0.4),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Icon(icon, color: color, size: 28)
                  .animate(target: animate ? 1 : 0)
                  .scaleXY(
                    begin: 1.0,
                    end: 1.3,
                    duration: 150.ms,
                    curve: Curves.easeOutBack,
                  )
                  .then()
                  .scaleXY(
                    begin: 1.3,
                    end: 1.0,
                    duration: 150.ms,
                    curve: Curves.easeIn,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTypography.label(color: Colors.white, size: 12),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }
}
