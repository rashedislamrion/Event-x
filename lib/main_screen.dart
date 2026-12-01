import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/user_provider.dart';
import 'screens/home_feed/home_feed_screen.dart';
import 'screens/explore/explore_screen.dart';
import 'screens/tickets/tickets_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/dashboard/dashboard_home_screen.dart';

class MainScreen extends StatefulWidget {
  final bool guestMode;

  const MainScreen({super.key, this.guestMode = false});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final isCompany = userProvider.isCompany;
    final isGuest = widget.guestMode || userProvider.isGuest;

    // Build screen list dynamically based on user role
    final List<Widget> screens = [
      const HomeFeedScreen(),
      const ExploreScreen(),
      const TicketsScreen(),
      if (isCompany) const DashboardHomeScreen(),
      const ProfileScreen(),
    ];

    final List<BottomNavigationBarItem> navItems = [
      const BottomNavigationBarItem(
        icon: Icon(Icons.home_filled),
        label: 'For You',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.explore_outlined),
        activeIcon: Icon(Icons.explore),
        label: 'Explore',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.confirmation_number_outlined),
        activeIcon: Icon(Icons.confirmation_number),
        label: 'Tickets',
      ),
      if (isCompany)
        const BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.person_outline),
        activeIcon: Icon(Icons.person),
        label: 'Profile',
      ),
    ];

    // Calculate restricted tab indices for guest mode
    // Tickets index is always 2
    // Profile index depends on whether dashboard tab exists
    final int ticketsIndex = 2;
    final int profileIndex = isCompany ? 4 : 3;

    return Scaffold(
      backgroundColor: AppColors.backgroundStart,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: IndexedStack(index: _selectedIndex, children: screens),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0D0D0D),
          border: Border(top: BorderSide(color: Color(0xFF1E1E1E), width: 0.5)),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xFF2979FF),
          unselectedItemColor: const Color(0xFF616161),
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: (index) {
            // Guest mode restrictions: block Tickets and Profile
            if (isGuest &&
                (index == ticketsIndex || index == profileIndex)) {
              _showLoginPrompt();
              return;
            }
            setState(() => _selectedIndex = index);
          },
          items: navItems,
        ),
      ),
    );
  }

  void _showLoginPrompt() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1F3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Login Required',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Please log in to access this feature.',
          style: TextStyle(color: Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF9966), Color(0xFFFF6B9D)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text(
                'Log In',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

