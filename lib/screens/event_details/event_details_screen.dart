import 'package:flutter/material.dart';
import '../../models/event_model.dart';
import '../../theme/app_theme.dart';
import 'widgets/event_header.dart';
import 'widgets/event_info_section.dart';
import 'widgets/attendance_section.dart';
import 'widgets/about_section.dart';
import 'widgets/organizer_section.dart';
import 'widgets/whos_coming_section.dart';
import 'widgets/bottom_ticket_bar.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundStart,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EventHeader(event: event),
                EventInfoSection(event: event),
                AttendanceSection(event: event),
                AboutSection(event: event),
                WhosComingSection(eventId: event.id),
                OrganizerSection(event: event),
                const SizedBox(height: 100), // Space for bottom bar
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomTicketBar(event: event),
          ),
        ],
      ),
    );
  }
}
