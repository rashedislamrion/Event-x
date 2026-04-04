import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../models/event_model.dart';
import '../../../theme/app_theme.dart';
import '../../event_details/event_details_screen.dart';

class WeekendSection extends StatelessWidget {
  const WeekendSection({super.key});

  @override
  Widget build(BuildContext context) {
    final weekendEvents = [
      Event(
        id: 'weekend_1',
        title: "Naveed's Comedy Special",
        categories: ["Comedy", "Live Show"],
        venue: "Gulshan 2, Dhaka",
        date: "14",
        month: "OCT",
        time: "8:00 PM - 10:30 PM",
        location: "Gulshan 2, Dhaka",
        price: 350,
        goingCount: 2400,
        friendsCount: 52,
        description: "Get ready for a night of non-stop laughter!",
        organizerName: "Dhaka Comedy Scene",
        organizerEventsCount: 15,
        organizerFollowersCount: 2400,
        imageUrl:
            "https://images.unsplash.com/photo-1514525253361-bee8718a300a?w=800",
        likes: 1200,
        comments: 45,
      ),
      Event(
        id: 'weekend_2',
        title: "Dhaka Art Summit 2024",
        categories: ["Art", "Exhibition"],
        venue: "Shilpakala Academy",
        date: "15",
        month: "OCT",
        time: "10:00 AM - 8:00 PM",
        location: "Ramna, Dhaka",
        price: 0,
        goingCount: 15000,
        friendsCount: 340,
        description: "Explore the best of South Asian art.",
        organizerName: "Samdani Art Foundation",
        organizerEventsCount: 3,
        organizerFollowersCount: 25000,
        imageUrl:
            "https://images.unsplash.com/photo-1531058240690-006c446962d8?w=400",
        likes: 4500,
        comments: 210,
      ),
      Event(
        id: 'weekend_3',
        title: "StartUp Dhaka Expo",
        categories: ["Business", "Tech"],
        venue: "ICCB, Bashundhara",
        date: "16",
        month: "OCT",
        time: "9:00 AM - 6:00 PM",
        location: "Basundhara, Dhaka",
        price: 200,
        goingCount: 8000,
        friendsCount: 120,
        description: "Connecting startups and investors.",
        organizerName: "StartUp Bangladesh",
        organizerEventsCount: 7,
        organizerFollowersCount: 15000,
        imageUrl:
            "https://images.unsplash.com/photo-1475721027785-f74dea327912?w=800",
        likes: 3200,
        comments: 78,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 32, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("This Weekend", style: AppTypography.title(size: 20)),
                GestureDetector(
                  onTap: () => HapticFeedback.lightImpact(),
                  child: Text(
                    "See All",
                    style: AppTypography.label(
                      color: AppColors.primaryBlue,
                      size: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: weekendEvents.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final event = weekendEvents[index];
              return _buildEventCard(context, event);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(BuildContext context, Event event) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                EventDetailsScreen(event: event),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          ),
        );
      },
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05), width: 1),
        ),
        child: Row(
          children: [
            // Thumbnail with Hero
            Hero(
              tag: 'event_image_${event.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: event.imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Container(color: Colors.white10),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${event.date} ${event.month} • 08:00 PM",
                    style: AppTypography.label(
                      color: AppColors.primaryBlue,
                      size: 10,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.title,
                    style: AppTypography.subtitle(size: 15),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: AppColors.textGrey,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.venue,
                          style: AppTypography.body(
                            color: AppColors.textGrey,
                            size: 12,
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
      ),
    );
  }
}
