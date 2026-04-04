import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../../../theme/app_theme.dart';

class ShareBottomSheet extends StatelessWidget {
  final String? title;
  final String? eventId;
  final String? content;

  const ShareBottomSheet({super.key, this.title, this.eventId, this.content});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {
        "icon": Icons.message,
        "label": "WhatsApp",
        "color": const Color(0xFF25D366),
      },
      {
        "icon": Icons.facebook,
        "label": "Facebook",
        "color": const Color(0xFF1877F2),
      },
      {
        "icon": Icons.camera_alt,
        "label": "Instagram",
        "color": const Color(0xFFE4405F),
      },
      {"icon": Icons.close, "label": "X", "color": Colors.black},
      {
        "icon": Icons.send,
        "label": "Telegram",
        "color": const Color(0xFF0088CC),
      },
      {
        "icon": Icons.chat,
        "label": "Messenger",
        "color": const Color(0xFF0084FF),
      },
      {"icon": Icons.link, "label": "Copy Link", "color": AppColors.textGrey},
      {
        "icon": Icons.more_horiz,
        "label": "More",
        "color": AppColors.primaryBlue,
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle Bar
          Container(
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Text("Share Event", style: AppTypography.title(size: 20)),
          const SizedBox(height: 32),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 24,
              crossAxisSpacing: 12,
              mainAxisExtent: 100,
            ),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              return _buildShareOption(context, option);
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildShareOption(BuildContext context, Map<String, dynamic> option) {
    return GestureDetector(
      onTap: () async {
        HapticFeedback.lightImpact();
        if (option["label"] == "Copy Link") {
          await Clipboard.setData(ClipboardData(text: content ?? ''));
          if (context.mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: AppColors.primaryBlue,
                content: Text(
                  "Link copied to clipboard!",
                  style: AppTypography.label(color: Colors.white),
                ),
              ),
            );
          }
        } else if (option["label"] == "More") {
          Navigator.pop(context);
          await Share.share('${title ?? ''}\n${content ?? ''}');
        } else {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.cardGrey,
              content: Text(
                "Opening ${option["label"]}...",
                style: AppTypography.body(size: 14),
              ),
            ),
          );
        }
      },
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: (option["color"] as Color).withValues(alpha: 0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: (option["color"] as Color).withValues(alpha: 0.2),
                width: 1.5,
              ),
            ),
            child: Icon(option["icon"], color: option["color"], size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            option["label"],
            style: AppTypography.label(color: AppColors.textGrey, size: 11),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
