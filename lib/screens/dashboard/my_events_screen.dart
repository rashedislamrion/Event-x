import 'package:flutter/material.dart';
import 'widgets/dashboard_event_card.dart';
import 'create_event_screen.dart';
import 'attendees_screen.dart';

class MyEventsScreen extends StatefulWidget {
  const MyEventsScreen({super.key});

  @override
  State<MyEventsScreen> createState() => _MyEventsScreenState();
}

class _MyEventsScreenState extends State<MyEventsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _tabs = ['All', 'Active', 'Upcoming', 'Past'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Demo event data — eventId maps to MockAttendeeData event IDs
  final List<Map<String, dynamic>> _events = const [
    {
      'id': 'event-1',
      'title': 'Dhaka Music Fest 2026',
      'date': 'Apr 20, 2026',
      'venue': 'Bangabandhu Stadium',
      'ticketsSold': 340,
      'totalTickets': 500,
      'revenue': 12000.0,
      'status': 'Active',
      'statusColor': 0xFF4CAF50,
    },
    {
      'id': 'event-2',
      'title': 'Tech Startup Summit',
      'date': 'Apr 25, 2026',
      'venue': 'Radisson Blu, Dhaka',
      'ticketsSold': 180,
      'totalTickets': 300,
      'revenue': 8500.0,
      'status': 'Active',
      'statusColor': 0xFF4CAF50,
    },
    {
      'id': 'event-3',
      'title': 'Food & Culture Fair',
      'date': 'May 02, 2026',
      'venue': 'Gulshan Convention Center',
      'ticketsSold': 95,
      'totalTickets': 200,
      'revenue': 4200.0,
      'status': 'Upcoming',
      'statusColor': 0xFF2979FF,
    },
    {
      'id': 'event-4',
      'title': 'Stand-Up Comedy Night',
      'date': 'May 10, 2026',
      'venue': 'Star Cineplex Lounge',
      'ticketsSold': 0,
      'totalTickets': 150,
      'revenue': 0.0,
      'status': 'Draft',
      'statusColor': 0xFF9E9E9E,
    },
    {
      'id': 'event-5',
      'title': 'Photography Workshop',
      'date': 'Mar 15, 2026',
      'venue': 'Alliance Française',
      'ticketsSold': 45,
      'totalTickets': 50,
      'revenue': 6750.0,
      'status': 'Completed',
      'statusColor': 0xFF9E9E9E,
    },
    {
      'id': 'event-6',
      'title': 'Indie Film Screening',
      'date': 'Feb 28, 2026',
      'venue': 'Bangladesh Shilpakala Academy',
      'ticketsSold': 120,
      'totalTickets': 120,
      'revenue': 3600.0,
      'status': 'Completed',
      'statusColor': 0xFF9E9E9E,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
        ),
        title: const Text(
          'My Events',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: const Color(0xFF2979FF),
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF9E9E9E),
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              dividerColor: Colors.transparent,
              tabs: _tabs.map((t) => Tab(text: t)).toList(),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildEventsList(_events),
          _buildEventsList(
              _events.where((e) => e['status'] == 'Active').toList()),
          _buildEventsList(
              _events.where((e) => e['status'] == 'Upcoming' || e['status'] == 'Draft').toList()),
          _buildEventsList(
              _events.where((e) => e['status'] == 'Completed').toList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateEventScreen()),
          );
        },
        backgroundColor: const Color(0xFF2979FF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Create Event',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildEventsList(List<Map<String, dynamic>> events) {
    if (events.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy,
              size: 64,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            const SizedBox(height: 16),
            const Text(
              'No events found',
              style: TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Column(
          children: [
            DashboardEventCard(
              title: event['title'],
              date: event['date'],
              venue: event['venue'],
              ticketsSold: event['ticketsSold'],
              totalTickets: event['totalTickets'],
              revenue: event['revenue'],
              status: event['status'],
              statusColor: Color(event['statusColor']),
              onTap: () => _openAttendees(context, event),
              onEdit: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Editing ${event['title']}'),
                    backgroundColor: const Color(0xFF2979FF),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
            ),
            // Quick-access attendees button
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: GestureDetector(
                onTap: () => _openAttendees(context, event),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      vertical: 10, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          const Color(0xFF4CAF50).withValues(alpha: 0.2),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.people_rounded,
                          color: Color(0xFF4CAF50), size: 16),
                      SizedBox(width: 8),
                      Text(
                        'View Guest List',
                        style: TextStyle(
                          color: Color(0xFF4CAF50),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }

  void _openAttendees(BuildContext context, Map<String, dynamic> event) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AttendeesScreen(
          eventId: event['id'] as String?,
          eventName: event['title'] as String?,
        ),
      ),
    );
  }
}
