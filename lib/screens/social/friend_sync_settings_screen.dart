import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class FriendSyncSettingsScreen extends StatefulWidget {
  const FriendSyncSettingsScreen({super.key});

  @override
  State<FriendSyncSettingsScreen> createState() =>
      _FriendSyncSettingsScreenState();
}

class _FriendSyncSettingsScreenState extends State<FriendSyncSettingsScreen> {
  bool _showLocationOnMap = true;
  bool _allowFriendRequests = true;
  bool _showAttendingEvents = true;
  bool _syncContacts = false;
  bool _syncFacebook = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF2A2A2A),
                width: 1,
              ),
            ),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          ),
        ),
        title: Text(
          'Friend Sync Settings',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(),
            const SizedBox(height: 24),
            _buildPrivacySection(),
            const SizedBox(height: 24),
            _buildSyncSection(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2979FF).withValues(alpha: 0.2),
                Colors.transparent,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF2979FF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.people,
                    color: Color(0xFF2979FF), size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Social Features',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'See where your friends are sitting and discover events together',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF9E9E9E),
                        fontSize: 13,
                      ),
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

  Widget _buildPrivacySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Privacy Controls',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          icon: Icons.location_on,
          title: 'Show My Seat on Map',
          subtitle: 'Friends can see where you\'re sitting',
          value: _showLocationOnMap,
          onChanged: (value) =>
              setState(() => _showLocationOnMap = value),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          icon: Icons.person_add,
          title: 'Allow Friend Requests',
          subtitle: 'Others can send you friend requests',
          value: _allowFriendRequests,
          onChanged: (value) =>
              setState(() => _allowFriendRequests = value),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          icon: Icons.visibility,
          title: 'Show Attending Events',
          subtitle: 'Friends can see which events you\'re going to',
          value: _showAttendingEvents,
          onChanged: (value) =>
              setState(() => _showAttendingEvents = value),
        ),
      ],
    );
  }

  Widget _buildSyncSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sync Friends From',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          icon: Icons.contacts,
          title: 'Sync Contacts',
          subtitle: 'Find friends from your phone contacts',
          value: _syncContacts,
          onChanged: (value) => setState(() => _syncContacts = value),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          icon: Icons.facebook,
          title: 'Sync Facebook',
          subtitle: 'Connect with Facebook friends',
          value: _syncFacebook,
          onChanged: (value) => setState(() => _syncFacebook = value),
          badge: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2979FF).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
              border:
                  Border.all(color: const Color(0xFF2979FF)),
            ),
            child: Text(
              'Coming Soon',
              style: GoogleFonts.inter(
                color: const Color(0xFF2979FF),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    Widget? badge,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color:
                      const Color(0xFF2979FF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child:
                    Icon(icon, color: const Color(0xFF2979FF), size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          badge,
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: const Color(0xFF9E9E9E),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: value,
                activeTrackColor: const Color(0xFF2979FF),
                thumbColor: WidgetStateProperty.all(Colors.white),
                onChanged: onChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
