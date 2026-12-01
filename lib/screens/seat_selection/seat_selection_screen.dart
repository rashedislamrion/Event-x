import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import '../../models/event_model.dart';
import '../../models/seat_model.dart';
import 'widgets/stage_view.dart';
import 'widgets/seat_grid.dart';
import 'widgets/legend_widget.dart';
import 'widgets/selection_bottom_bar.dart';
import '../group_booking/friend_selection_screen.dart';
import '../../models/group_booking_model.dart';
import 'advanced_seat_map_screen.dart';

class SeatSelectionScreen extends StatefulWidget {
  final Event event;

  const SeatSelectionScreen({super.key, required this.event});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late List<Seat> _seats;
  List<Seat> get _selected => _seats.where((s) => s.isSelected).toList();

  static const _maxSeats = 10;

  // NEW: Group booking variables
  bool _isGroupMode = false;
  // ignore: unused_field - Part of Task 2 group booking infrastructure
  final List<SeatAssignment> _seatAssignments = [];

  // NEW: Social seating variables
  bool _showFriends = true;
  late List<Friend> _attendingFriends;
  late Map<String, Friend> _friendSeatMap;

  @override
  void initState() {
    super.initState();
    _seats = generateDummySeats();

    // Load attending friends
    _attendingFriends =
        MockAttendingFriends.getAttendingFriends(widget.event.id);
    _friendSeatMap = {};
    for (final friend in _attendingFriends) {
      if (friend.seatId != null && friend.showOnMap) {
        _friendSeatMap[friend.seatId!] = friend;
      }
    }
  }

  void _onSeatTap(Seat tapped) {
    final index = _seats.indexWhere((s) => s.id == tapped.id);
    if (index == -1) return;

    final seat = _seats[index];

    // If already selected → deselect
    if (seat.isSelected) {
      setState(() => _seats[index] = seat.copyWith(isSelected: false));
      return;
    }

    // Check max limit
    if (_selected.length >= _maxSeats) {
      _showMaxDialog();
      return;
    }

    setState(() => _seats[index] = seat.copyWith(isSelected: true));
  }

  void _showMaxDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Limit Reached',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'You can select up to $_maxSeats seats only.',
          style: GoogleFonts.inter(color: const Color(0xFF9E9E9E)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: GoogleFonts.inter(color: const Color(0xFF2979FF)),
            ),
          ),
        ],
      ),
    );
  }

  void _onCheckout() {
    if (_selected.isEmpty) return;

    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF2979FF).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.rocket_launch_rounded,
                color: Color(0xFF2979FF),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Payment Screen',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment screen coming soon!',
              style: GoogleFonts.inter(color: const Color(0xFF9E9E9E)),
            ),
            const SizedBox(height: 12),
            _summaryRow('Seats', _selected.map((s) => s.id).join(', ')),
            _summaryRow('Total', '৳${_selected.length * 500}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.inter(color: const Color(0xFF2979FF)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: GoogleFonts.inter(
              color: const Color(0xFF9E9E9E),
              fontSize: 13,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupModeToggle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildModeButton('Solo', !_isGroupMode),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _buildModeButton('Adda Plan', _isGroupMode),
          ),
        ],
      ),
    );
  }

  Widget _buildModeButton(String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isGroupMode = label == 'Adda Plan';
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                )
              : null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF9E9E9E),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildInviteFriendsButton() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B9D), Color(0xFFFF9966)],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B9D).withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FriendSelectionScreen(
                  selectedSeats: _selected,
                  eventName: widget.event.title,
                  seatPrice: 500, // Use actual seat price
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.group_add, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                'Invite Friends (${_selected.length} seats)',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── NEW: Advanced Seat Map Navigation ──────────────────────────────

  Widget _buildAdvancedMapButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFFF9800).withValues(alpha: 0.15),
                  const Color(0xFFFF6B00).withValues(alpha: 0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFFF9800).withValues(alpha: 0.3),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AdvancedSeatMapScreen(
                        eventId: widget.event.id,
                        eventName: widget.event.title,
                        venueName: widget.event.venue,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF9800), Color(0xFFFF6B00)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.stadium,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Large Venue View',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '50k+ seats • Zoom & pan • Stadium map',
                              style: GoogleFonts.inter(
                                color: const Color(0xFFFF9800),
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Color(0xFFFF9800),
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── NEW: Social Seating Widgets ──────────────────────────────────────

  Widget _buildFriendFilterToggle() {
    final friendCount =
        _attendingFriends.where((f) => f.showOnMap).length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.people,
                  color: _showFriends
                      ? const Color(0xFF2979FF)
                      : const Color(0xFF9E9E9E),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Show Friends ($friendCount here)',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(
                  height: 28,
                  child: Switch(
                    value: _showFriends,
                    activeTrackColor: const Color(0xFF2979FF),
                    thumbColor:
                        WidgetStateProperty.all(Colors.white),
                    onChanged: (value) {
                      setState(() => _showFriends = value);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFriendProfile(Friend friend) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 300),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color:
                      const Color(0xFF1A1A1A).withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF2979FF),
                            Color(0xFF1565C0)
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2979FF)
                                .withValues(alpha: 0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          friend.avatar ?? '👤',
                          style: const TextStyle(fontSize: 40),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Name
                    Text(
                      friend.name,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Seat info
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2979FF)
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: const Color(0xFF2979FF)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.event_seat,
                              color: Color(0xFF2979FF), size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Seat ${friend.seatId}',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF2979FF),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF2979FF),
                                  Color(0xFF1565C0)
                                ],
                              ),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                borderRadius:
                                    BorderRadius.circular(12),
                                child: const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.chat_bubble,
                                        color: Colors.white,
                                        size: 18),
                                    SizedBox(width: 6),
                                    Text(
                                      'Message',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () =>
                                  Navigator.pop(context),
                              borderRadius:
                                  BorderRadius.circular(12),
                              child: const Icon(Icons.close,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Column(
        children: [
          // ── HEADER ──
          _Header(event: widget.event),

          // ── SCROLLABLE CONTENT ──
          Expanded(
            child: RepaintBoundary(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Group Mode Toggle
                    _buildGroupModeToggle(),

                    // NEW: Friend Filter Toggle
                    _buildFriendFilterToggle(),

                    // NEW: Advanced Seat Map button (for large venues)
                    _buildAdvancedMapButton(),

                    const SizedBox(height: 8),

                    // Stage
                    const StageView(),

                    // Seat grid section heading
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
                      child: Row(
                        children: [
                          Text(
                            'Choose Your Seats',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1A1A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${_selected.length}/$_maxSeats',
                              style: GoogleFonts.inter(
                                color: _selected.length >= _maxSeats
                                    ? const Color(0xFFFF9800)
                                    : const Color(0xFF9E9E9E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Seat Grid (with friend overlay support)
                    SeatGrid(
                      seats: _seats,
                      onSeatTap: _onSeatTap,
                      friendSeatMap: _friendSeatMap,
                      showFriends: _showFriends,
                      onFriendTap: _showFriendProfile,
                    ),

                    // Legend
                    const LegendWidget(),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),

          // ── BOTTOM BAR ──
          Column(
            children: [
              if (_isGroupMode && _selected.isNotEmpty) ...[
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _buildInviteFriendsButton(),
                ),
                const SizedBox(height: 4),
              ],
              SelectionBottomBar(
                  selectedSeats: _selected, onCheckout: _onCheckout),
            ],
          ),
        ],
      ),
    );
  }
}

// ── HEADER WIDGET ────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final Event event;
  const _Header({required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(bottom: BorderSide(color: Color(0xFF1A1A1A), width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 68,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Back button
              Positioned(
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF2A2A2A),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),

              // Center title
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Select Seats',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.title} • ${event.venue}',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF9E9E9E),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
