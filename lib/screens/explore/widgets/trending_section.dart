import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../models/event_model.dart';
import '../../../theme/app_theme.dart';
import '../../event_details/event_details_screen.dart';

class TrendingSection extends StatefulWidget {
  const TrendingSection({super.key});

  @override
  State<TrendingSection> createState() => _TrendingSectionState();
}

class _TrendingSectionState extends State<TrendingSection> {
  late PageController _pageController;
  double _currentPage = 0;

  final List<Event> trendingEvents = [
    Event(
      id: 'trending_1',
      title: "Coke Studio Live",
      categories: ["Concert", "Music"],
      venue: "Army Stadium, Dhaka",
      date: "24",
      month: "MAY",
      time: "7:00 PM - 11:00 PM",
      location: "Dhaka Cantonment",
      price: 1500,
      goingCount: 12500,
      friendsCount: 248,
      description: "Experience the magic of Coke Studio Bangla live!",
      organizerName: "Coke Studio Bangladesh",
      organizerEventsCount: 8,
      organizerFollowersCount: 50000,
      imageUrl:
          "https://images.unsplash.com/photo-1540039155733-5bb30b53aa14?w=800",
      likes: 8500,
      comments: 420,
    ),
    Event(
      id: 'trending_2',
      title: "BPL Final 2026",
      categories: ["Sports", "Cricket"],
      venue: "Mirpur Stadium",
      date: "15",
      month: "JUN",
      time: "6:00 PM - 10:00 PM",
      location: "Mirpur, Dhaka",
      price: 800,
      goingCount: 25000,
      friendsCount: 120,
      description: "The grand finale of the Bangladesh Premier League!",
      organizerName: "BCB",
      organizerEventsCount: 12,
      organizerFollowersCount: 100000,
      imageUrl:
          "https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=800",
      likes: 12000,
      comments: 890,
    ),
    Event(
      id: 'trending_3',
      title: "Dhaka Jazz Fest",
      categories: ["Music", "Jazz"],
      venue: "Hatirjheel, Dhaka",
      date: "08",
      month: "JUL",
      time: "8:00 PM - 11:30 PM",
      location: "Hatirjheel, Dhaka",
      price: 500,
      goingCount: 4300,
      friendsCount: 56,
      description: "A night of soulful jazz music under the stars.",
      organizerName: "Jazz Dhaka",
      organizerEventsCount: 5,
      organizerFollowersCount: 12000,
      imageUrl:
          "https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=800",
      likes: 4300,
      comments: 156,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToDetails(Event event) {
    HapticFeedback.selectionClick();
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            EventDetailsScreen(event: event),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Trending in Dhaka", style: AppTypography.title(size: 20)),
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                },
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
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: trendingEvents.length,
            itemBuilder: (context, index) {
              final event = trendingEvents[index];
              double offset = (_currentPage - index).abs();
              return _buildParallaxCard(event, offset);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildParallaxCard(Event event, double offset) {
    return Transform.scale(
      scale: 1 - (offset * 0.1),
      child: GestureDetector(
        onTap: () => _navigateToDetails(event),
        child: Container(
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Parallax Image
              Positioned.fill(
                left: -offset * 50,
                right: offset * 50,
                child: Hero(
                  tag: 'event_image_${event.id}',
                  child: Image.network(event.imageUrl, fit: BoxFit.cover),
                ),
              ),
              // Gradient Overlay
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                      ],
                    ),
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "${event.date} ${event.month}",
                        style: AppTypography.label(
                          color: Colors.white,
                          size: 10,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.title,
                          style: AppTypography.title(size: 18),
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
