import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import 'dart:math';
import '../../models/advanced_seat_model.dart';
import '../../models/group_booking_model.dart';
import '../../utils/quadtree.dart';
import '../../utils/venue_layout_generator.dart';
import 'widgets/advanced_seat_map_painter.dart';

class AdvancedSeatMapScreen extends StatefulWidget {
  final String eventId;
  final String eventName;
  final String venueName;

  const AdvancedSeatMapScreen({
    super.key,
    required this.eventId,
    required this.eventName,
    this.venueName = 'Army Stadium',
  });

  @override
  State<AdvancedSeatMapScreen> createState() => _AdvancedSeatMapScreenState();
}

class _AdvancedSeatMapScreenState extends State<AdvancedSeatMapScreen>
    with SingleTickerProviderStateMixin {
  late VenueLayout _venue;
  late QuadTreeNode _quadTree;
  final Set<String> _selectedSeatIds = {};
  final Map<String, String> _friendSeats = {};
  bool _showFriends = true;
  bool _isGroupMode = false;
  bool _isLoading = true;
  String? _selectedSection;

  // Performance stats (debug)
  // ignore: unused_field - Debug infrastructure for performance monitoring
  int _lastQueryTimeUs = 0;

  final TransformationController _transformController =
      TransformationController();

  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  static const int _maxSeats = 10;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );

    // Build venue asynchronously to avoid jank
    Future.microtask(() {
      _initializeVenue();
      _loadFriendSeats();
      setState(() => _isLoading = false);
      _animController.forward();
    });
  }

  void _initializeVenue() {
    _venue = VenueLayoutGenerator.generateLargeVenue(
      id: widget.eventId,
      name: widget.venueName,
    );

    // Build QuadTree for fast seat lookup
    _quadTree = QuadTreeNode(
      QTRectangle(0, 0, _venue.width, _venue.height),
      capacity: 4,
    );

    for (final seat in _venue.allSeats) {
      _quadTree.insert(seat);
    }
  }

  void _loadFriendSeats() {
    final friends =
        MockAttendingFriends.getAttendingFriends(widget.eventId);
    for (final friend in friends) {
      if (friend.seatId != null && friend.showOnMap) {
        // Map basic seat IDs to advanced section seats for demo
        // e.g., "A1" -> "A-1-1" (section A, row 1, col 1)
        final advancedId = 'A-${friend.seatId!.substring(0, 1).codeUnitAt(0) - 64}-${friend.seatId!.substring(1)}';
        _friendSeats[advancedId] = friend.avatar ?? '👤';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: _isLoading ? _buildLoadingState() : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2979FF)),
              backgroundColor: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Loading 50,000+ seats...',
            style: GoogleFonts.inter(
              color: const Color(0xFF9E9E9E),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Column(
        children: [
          _buildHeader(),
          _buildControlBar(),
          _buildSectionLegend(),
          Expanded(child: _buildInteractiveMap()),
          _buildBottomBar(),
        ],
      ),
    );
  }

  // ── HEADER ─────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(
          bottom: BorderSide(color: Color(0xFF1A1A1A), width: 1),
        ),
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
                    'Advanced Seat Map',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF2979FF).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${_venue.totalSeats.toString()} seats',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF2979FF),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.venueName,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Zoom controls
              Positioned(
                right: 16,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildIconButton(Icons.zoom_out, _zoomOut),
                    const SizedBox(width: 4),
                    _buildIconButton(Icons.zoom_in, _zoomIn),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  // ── CONTROLS ───────────────────────────────────────────────────────────

  Widget _buildControlBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          // Friend toggle (Task 3)
          Expanded(
            child: _buildControlToggle(
              icon: Icons.people,
              label: 'Friends',
              isActive: _showFriends,
              onTap: () => setState(() => _showFriends = !_showFriends),
            ),
          ),
          const SizedBox(width: 10),
          // Group mode toggle (Task 2)
          Expanded(
            child: _buildControlToggle(
              icon: Icons.group_add,
              label: 'Adda Plan',
              isActive: _isGroupMode,
              onTap: () => setState(() => _isGroupMode = !_isGroupMode),
            ),
          ),
          const SizedBox(width: 10),
          // Reset view
          _buildControlToggle(
            icon: Icons.center_focus_strong,
            label: 'Reset',
            isActive: false,
            onTap: _resetView,
            compact: true,
          ),
        ],
      ),
    );
  }

  Widget _buildControlToggle({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
    bool compact = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 42,
            padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 14),
            decoration: BoxDecoration(
              gradient: isActive
                  ? const LinearGradient(
                      colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                    )
                  : null,
              color: isActive
                  ? null
                  : const Color(0xFF1A1A1A).withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isActive
                    ? const Color(0xFF2979FF).withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
              children: [
                Icon(
                  icon,
                  color: isActive ? Colors.white : const Color(0xFF9E9E9E),
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: GoogleFonts.inter(
                    color: isActive ? Colors.white : const Color(0xFF9E9E9E),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── SECTION LEGEND ─────────────────────────────────────────────────────

  Widget _buildSectionLegend() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildLegendChip(const Color(0xFF4CAF50), 'Available'),
          _buildLegendChip(const Color(0xFF2979FF), 'Selected'),
          _buildLegendChip(const Color(0xFF424242), 'Sold'),
          const SizedBox(width: 10),
          // Section filter chips
          ...(_venue.sections.map((s) => _buildSectionFilterChip(s))),
        ],
      ),
    );
  }

  Widget _buildLegendChip(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.inter(
              color: const Color(0xFF9E9E9E),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionFilterChip(VenueSection section) {
    final isSelected = _selectedSection == section.id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedSection =
                _selectedSection == section.id ? null : section.id;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? section.color.withValues(alpha: 0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: section.color.withValues(alpha: isSelected ? 0.6 : 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: section.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                section.name,
                style: GoogleFonts.inter(
                  color: isSelected ? section.color : const Color(0xFF9E9E9E),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── INTERACTIVE MAP ────────────────────────────────────────────────────

  Widget _buildInteractiveMap() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Map
            InteractiveViewer(
              transformationController: _transformController,
              minScale: 0.3,
              maxScale: 5.0,
              boundaryMargin: const EdgeInsets.all(200),
              constrained: false,
              child: GestureDetector(
                onTapDown: _handleTapDown,
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: Size(_venue.width, _venue.height),
                    painter: AdvancedSeatMapPainter(
                      venue: _venue,
                      selectedSeatIds: _selectedSeatIds,
                      friendSeats: _friendSeats,
                      showFriends: _showFriends,
                    ),
                  ),
                ),
              ),
            ),

            // Pinch-to-zoom hint (fades after first interaction)
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A).withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.pinch, color: Color(0xFF9E9E9E), size: 14),
                      const SizedBox(width: 6),
                      Text(
                        'Pinch to zoom • Tap to select',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTapDown(TapDownDetails details) {
    final stopwatch = Stopwatch()..start();

    // Get inverse transformation matrix
    final matrix = _transformController.value.clone();
    matrix.invert();

    // Convert screen coordinates to canvas coordinates
    final localPoint = details.localPosition;
    final canvasX = matrix[0] * localPoint.dx +
        matrix[4] * localPoint.dy +
        matrix[12];
    final canvasY = matrix[1] * localPoint.dx +
        matrix[5] * localPoint.dy +
        matrix[13];

    // Use QuadTree for O(log N) lookup
    final seat = _quadTree.findNearest(canvasX, canvasY, maxDistance: 15);

    stopwatch.stop();
    _lastQueryTimeUs = stopwatch.elapsedMicroseconds;

    if (seat != null && seat.status == AdvancedSeatStatus.available) {
      setState(() {
        if (_selectedSeatIds.contains(seat.id)) {
          _selectedSeatIds.remove(seat.id);
        } else {
          if (_selectedSeatIds.length >= _maxSeats) {
            _showMaxDialog();
            return;
          }
          _selectedSeatIds.add(seat.id);
        }
      });

      HapticFeedback.selectionClick();
    } else if (seat != null && seat.status == AdvancedSeatStatus.sold) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'This seat is already booked',
            style: GoogleFonts.inter(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1A1A1A),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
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

  void _zoomIn() {
    final currentScale = _transformController.value.getMaxScaleOnAxis();
    if (currentScale < 5.0) {
      final center = MediaQuery.of(context).size / 2;
      // Build zoom transformation: translate to center, scale, translate back
      final toCenter = Matrix4.identity()..setTranslationRaw(center.width, center.height, 0);
      final scaleMatrix = Matrix4.identity()..setEntry(0, 0, 1.3)..setEntry(1, 1, 1.3)..setEntry(2, 2, 1.3);
      final fromCenter = Matrix4.identity()..setTranslationRaw(-center.width, -center.height, 0);
      _transformController.value = _transformController.value * toCenter * scaleMatrix * fromCenter;
    }
  }

  void _zoomOut() {
    final currentScale = _transformController.value.getMaxScaleOnAxis();
    if (currentScale > 0.3) {
      final center = MediaQuery.of(context).size / 2;
      final toCenter = Matrix4.identity()..setTranslationRaw(center.width, center.height, 0);
      final scaleMatrix = Matrix4.identity()..setEntry(0, 0, 0.7)..setEntry(1, 1, 0.7)..setEntry(2, 2, 0.7);
      final fromCenter = Matrix4.identity()..setTranslationRaw(-center.width, -center.height, 0);
      _transformController.value = _transformController.value * toCenter * scaleMatrix * fromCenter;
    }
  }

  void _resetView() {
    _transformController.value = Matrix4.identity();
  }

  // ── BOTTOM BAR ─────────────────────────────────────────────────────────

  Widget _buildBottomBar() {
    // Find selected seats to compute price
    final selectedSeats = <AdvancedSeat>[];
    for (final section in _venue.sections) {
      for (final seat in section.seats) {
        if (_selectedSeatIds.contains(seat.id)) {
          selectedSeats.add(seat);
        }
      }
    }

    final totalPrice =
        selectedSeats.fold<double>(0, (sum, seat) => sum + seat.price);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        border: const Border(
          top: BorderSide(color: Color(0xFF1E1E1E)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Selected seats info chips
            if (_selectedSeatIds.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                height: 32,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: min(_selectedSeatIds.length, 5),
                  itemBuilder: (context, index) {
                    final seatId = _selectedSeatIds.elementAt(index);
                    return Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color:
                            const Color(0xFF2979FF).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF2979FF)
                              .withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.event_seat,
                              color: Color(0xFF2979FF), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            seatId,
                            style: GoogleFonts.inter(
                              color: const Color(0xFF2979FF),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Price info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_selectedSeatIds.length} seat${_selectedSeatIds.length != 1 ? 's' : ''} selected',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '৳${totalPrice.toStringAsFixed(0)}',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF2979FF),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                // Continue button
                GestureDetector(
                  onTap:
                      _selectedSeatIds.isEmpty ? null : _proceedToCheckout,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    decoration: BoxDecoration(
                      gradient: _selectedSeatIds.isNotEmpty
                          ? const LinearGradient(
                              colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                            )
                          : null,
                      color: _selectedSeatIds.isEmpty
                          ? const Color(0xFF2A2A2A)
                          : null,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: _selectedSeatIds.isNotEmpty
                          ? [
                              BoxShadow(
                                color: const Color(0xFF2979FF)
                                    .withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        'Continue',
                        style: GoogleFonts.inter(
                          color: _selectedSeatIds.isEmpty
                              ? const Color(0xFF616161)
                              : Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _proceedToCheckout() {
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
              'Checkout',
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
              '✓ ${_selectedSeatIds.length} seats selected from ${widget.venueName}',
              style: GoogleFonts.inter(
                color: const Color(0xFF9E9E9E),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Payment screen coming soon!',
              style: GoogleFonts.inter(
                color: const Color(0xFF9E9E9E),
                fontSize: 13,
              ),
            ),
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

  @override
  void dispose() {
    _transformController.dispose();
    _animController.dispose();
    super.dispose();
  }
}
