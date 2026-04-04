import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'dart:ui';
import 'widgets/event_card.dart';
import 'widgets/category_chips.dart';
import '../../models/event_model.dart';
import '../location_selector/location_selector_sheet.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  String _currentLocation = 'Dhaka';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundStart,
      body: Stack(
        children: [
          // FULL SCREEN FEED
          PageView.builder(
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            itemCount: dummyEvents.length,
            itemBuilder: (context, index) {
              return EventCard(event: dummyEvents[index]);
            },
          ),

          // TOP OVERLAYS
          Positioned(top: 0, left: 0, right: 0, child: _buildTopOverlay()),
        ],
      ),
      // bottomNavigationBar removed, will be handled by MainScreen
    );
  }

  Widget _buildTopOverlay() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top Bar with Blur
        ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 10,
                left: 16,
                right: 16,
                bottom: 15,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.2),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.white.withValues(alpha: 0.05),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: AppColors.primaryBlue,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _showLocationPicker(),
                    child: Row(
                      children: [
                        Text(
                          _currentLocation,
                          style: AppTypography.subtitle(size: 16),
                        ),
                        const Icon(Icons.arrow_drop_down, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Category Filter
        const CategoryChips(),
      ],
    );
  }

  void _showLocationPicker() async {
    final selectedCity = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isDismissible: true,
      enableDrag: true,
      isScrollControlled: false,
      builder: (context) =>
          LocationSelectorSheet(currentCity: _currentLocation),
    );

    if (selectedCity != null) {
      setState(() {
        _currentLocation = selectedCity;
        // Refresh events for new location logic would go here
      });
    }
  }
}
