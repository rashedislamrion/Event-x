import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/profile_models.dart';
import '../../../models/event_model.dart';
import 'widgets/favorite_event_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<FavoriteEvent> _favorites;

  @override
  void initState() {
    super.initState();
    // Initialize with dummy data
    _favorites = [
      FavoriteEvent.fromEvent(dummyEvents[1], isPast: false), // Coke Studio
      FavoriteEvent.fromEvent(dummyEvents[0], isPast: false), // Naveed's Comedy
      FavoriteEvent(
        id: '3',
        title: "Dhaka Rock Fest",
        venue: "ICCB Expo Zone",
        date: "SEP 18",
        time: "10:00 AM",
        location: "Dhaka",
        price: 800,
        imageUrl:
            "https://images.unsplash.com/photo-1459749411177-042180ce673c?w=800",
        goingCount: 5000,
        friendsCount: 20,
        description: "Past rock fest",
        categories: ["Music"],
        organizerName: "Rock events",
        organizerEventsCount: 5,
        organizerFollowersCount: 1000,
        likes: 1200,
        comments: 45,
        isPast: true,
        isFavorited: false,
      ),
      FavoriteEvent(
        id: '4',
        title: "Modern Art Week",
        venue: "Shilpakala Academy",
        date: "AUG 20",
        time: "10:00 AM",
        location: "Dhaka",
        price: 200,
        imageUrl:
            "https://images.unsplash.com/photo-1541963463532-d68292c34b19?w=800",
        goingCount: 2000,
        friendsCount: 10,
        description: "Past art week",
        categories: ["Art"],
        organizerName: "Art society",
        organizerEventsCount: 3,
        organizerFollowersCount: 500,
        likes: 800,
        comments: 23,
        isPast: true,
        isFavorited: true,
      ),
    ];
  }

  void _toggleFavorite(String id) {
    setState(() {
      final index = _favorites.indexWhere((e) => e.id == id);
      if (index != -1) {
        _favorites[index].isFavorited = !_favorites[index].isFavorited;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final upcoming = _favorites.where((e) => !e.isPast).toList();
    final past = _favorites.where((e) => e.isPast).toList();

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
                child: _favorites.isEmpty
                    ? _buildEmptyState()
                    : SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (upcoming.isNotEmpty) ...[
                              _buildSectionHeader("UPCOMING"),
                              ...upcoming.map(
                                (e) => FavoriteEventCard(
                                  event: e,
                                  onTap: () {},
                                  onFavoriteToggle: () => _toggleFavorite(e.id),
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],
                            if (past.isNotEmpty) ...[
                              _buildSectionHeader("PAST EVENTS"),
                              ...past.map(
                                (e) => FavoriteEventCard(
                                  event: e,
                                  onTap: () {},
                                  onFavoriteToggle: () => _toggleFavorite(e.id),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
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
          const SizedBox(width: 16),
          Text("Favorites", style: AppTypography.title(size: 22)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        title,
        style: AppTypography.label(
          color: const Color(0xFF757575),
          size: 12,
        ).copyWith(letterSpacing: 2.0),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: AppColors.textGrey.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 24),
          Text(
            "No favorites yet",
            style: AppTypography.subtitle(color: AppColors.textGrey),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              "Browse Events",
              style: AppTypography.body(
                color: Colors.white,
                size: 16,
              ).copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
