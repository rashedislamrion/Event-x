import 'package:flutter/material.dart';
import '../../models/attendee_model.dart';
import '../../utils/csv_exporter.dart';
import 'widgets/attendee_card.dart';
import 'widgets/filter_bottom_sheet.dart';
import 'attendee_details_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Guest List Management screen.
///
/// Can be opened from the dashboard Quick Actions (no event specified, shows all)
/// or from My Events screen with [eventId] + [eventName] for per-event attendees.
class AttendeesScreen extends StatefulWidget {
  /// If provided, only shows attendees for this event.
  final String? eventId;

  /// Display name for the event (shown in AppBar when filtering by event).
  final String? eventName;

  const AttendeesScreen({
    super.key,
    this.eventId,
    this.eventName,
  });

  @override
  State<AttendeesScreen> createState() => _AttendeesScreenState();
}

class _AttendeesScreenState extends State<AttendeesScreen>
    with TickerProviderStateMixin {
  // ─── Data ───────────────────────────────────────────────
  List<Attendee> _allAttendees = [];
  List<Attendee> _filteredAttendees = [];

  // ─── Selection ──────────────────────────────────────────
  final Set<String> _selectedIds = {};
  bool _isSelectionMode = false;

  // ─── Search ─────────────────────────────────────────────
  final TextEditingController _searchController = TextEditingController();

  // ─── Active event filter chip ────────────────────────────
  String _selectedEventFilter = 'All Events';

  // ─── Advanced filters ────────────────────────────────────
  CheckInStatus? _filterCheckInStatus;
  String? _filterTicketType;
  bool _showVIPOnly = false;
  bool _showGuestPassOnly = false;

  // ─── Tab animation ───────────────────────────────────────
  late final AnimationController _fabController;

  // ─── Known events ────────────────────────────────────────
  final List<Map<String, String>> _knownEvents = const [
    {'id': 'event-1', 'name': 'Dhaka Music Fest 2026'},
    {'id': 'event-2', 'name': 'Tech Startup Summit'},
    {'id': 'event-3', 'name': 'Food & Culture Fair'},
  ];

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _loadAttendees();
    _searchController.addListener(_filterAttendees);

    // Pre-select event if coming from My Events
    if (widget.eventId != null && widget.eventName != null) {
      _selectedEventFilter = widget.eventName!;
    }
  }

  void _loadAttendees() {
    _allAttendees = MockAttendeeData.getAllAttendees();
    _filteredAttendees = _applyFilters(_allAttendees);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fabController.forward();
    });
  }

  void _filterAttendees() {
    setState(() {
      _filteredAttendees = _applyFilters(_allAttendees);
    });
  }

  List<Attendee> _applyFilters(List<Attendee> source) {
    return source.where((attendee) {
      // Event filter (chip bar)
      if (_selectedEventFilter != 'All Events') {
        if (attendee.eventName != _selectedEventFilter) return false;
      }

      // Search query
      final query = _searchController.text.toLowerCase().trim();
      if (query.isNotEmpty) {
        final matchesName =
            attendee.name.toLowerCase().contains(query);
        final matchesPhone = attendee.phone.contains(query);
        final matchesTicket =
            attendee.ticketNumber.toLowerCase().contains(query);
        final matchesEmail = attendee.email.toLowerCase().contains(query);
        if (!matchesName && !matchesPhone && !matchesTicket && !matchesEmail) {
          return false;
        }
      }

      // Check-in status filter
      if (_filterCheckInStatus != null &&
          attendee.checkInStatus != _filterCheckInStatus) {
        return false;
      }

      // Ticket type filter
      if (_filterTicketType != null &&
          attendee.ticketType != _filterTicketType) {
        return false;
      }

      // VIP filter
      if (_showVIPOnly && !attendee.isVIP) return false;

      // Guest pass filter
      if (_showGuestPassOnly && !attendee.isGuestPass) return false;

      return true;
    }).toList();
  }

  bool get _hasActiveFilters =>
      _filterCheckInStatus != null ||
      _filterTicketType != null ||
      _showVIPOnly ||
      _showGuestPassOnly;

  int get _checkedInCount => _allAttendees
      .where((a) => a.checkInStatus == CheckInStatus.checkedIn)
      .length;

  int get _vipCount => _allAttendees.where((a) => a.isVIP).length;

  // ─── Build ───────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildStatsRow(),
          _buildSearchBar(),
          _buildEventFilterChips(),
          _buildQuickFilterChips(),
          if (_isSelectionMode) _buildBulkActionsBar(),
          Expanded(
            child: _buildAttendeeList(),
          ),
        ],
      ),
      floatingActionButton: _buildExportFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0A0A0A),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios,
            size: 20, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.eventName != null ? widget.eventName! : 'Guest List',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${_filteredAttendees.length} attendees',
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 12,
            ),
          ),
        ],
      ),
      actions: [
        // Selection mode toggle
        Container(
          margin: const EdgeInsets.only(right: 4),
          child: IconButton(
            icon: Icon(
              _isSelectionMode ? Icons.close : Icons.checklist_rounded,
              color: _isSelectionMode
                  ? const Color(0xFFE91E63)
                  : Colors.white,
            ),
            onPressed: () {
              setState(() {
                _isSelectionMode = !_isSelectionMode;
                if (!_isSelectionMode) _selectedIds.clear();
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    final total = _allAttendees.length;
    final pct = total > 0 ? (_checkedInCount / total * 100) : 0.0;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1C2952), Color(0xFF0D1B3E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF2979FF).withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2979FF).withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStatItem(
            '$total',
            'Total',
            Icons.people_rounded,
            const Color(0xFF2979FF),
          ),
          _buildDivider(),
          _buildStatItem(
            '$_checkedInCount',
            'Checked In',
            Icons.check_circle_rounded,
            const Color(0xFF4CAF50),
          ),
          _buildDivider(),
          _buildStatItem(
            '${pct.toStringAsFixed(0)}%',
            'Rate',
            Icons.trending_up_rounded,
            const Color(0xFFFF9800),
          ),
          _buildDivider(),
          _buildStatItem(
            '$_vipCount',
            'VIP',
            Icons.star_rounded,
            const Color(0xFFFFD700),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2);
  }

  Widget _buildStatItem(
      String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 36,
      color: Colors.white.withValues(alpha: 0.08),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded,
              color: Color(0xFF616161), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: const InputDecoration(
                hintText:
                    'Search name, phone, ticket, email...',
                hintStyle: TextStyle(
                    color: Color(0xFF616161), fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
              },
              child: const Icon(Icons.clear,
                  color: Color(0xFF9E9E9E), size: 18),
            ),
        ],
      ),
    );
  }

  Widget _buildEventFilterChips() {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildEventChip('All Events'),
          ..._knownEvents.map((e) => _buildEventChip(e['name']!)),
        ],
      ),
    );
  }

  Widget _buildEventChip(String name) {
    final isSelected = _selectedEventFilter == name;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedEventFilter = name);
        _filterAttendees();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                )
              : null,
          color: isSelected ? null : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2979FF)
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : const Color(0xFF9E9E9E),
              fontSize: 12,
              fontWeight: isSelected
                  ? FontWeight.w600
                  : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickFilterChips() {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(top: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildFilterChip(
            icon: Icons.tune_rounded,
            label: 'Filters',
            onTap: _showFilterSheet,
            isActive: _hasActiveFilters,
            activeColor: const Color(0xFF9C27B0),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: Icons.check_circle_rounded,
            label: 'Checked In',
            onTap: () {
              setState(() {
                _filterCheckInStatus =
                    _filterCheckInStatus == CheckInStatus.checkedIn
                        ? null
                        : CheckInStatus.checkedIn;
              });
              _filterAttendees();
            },
            isActive: _filterCheckInStatus == CheckInStatus.checkedIn,
            activeColor: const Color(0xFF4CAF50),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: Icons.radio_button_unchecked,
            label: 'Pending',
            onTap: () {
              setState(() {
                _filterCheckInStatus =
                    _filterCheckInStatus == CheckInStatus.notCheckedIn
                        ? null
                        : CheckInStatus.notCheckedIn;
              });
              _filterAttendees();
            },
            isActive:
                _filterCheckInStatus == CheckInStatus.notCheckedIn,
            activeColor: const Color(0xFFFF9800),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: Icons.star_rounded,
            label: 'VIP',
            onTap: () {
              setState(() => _showVIPOnly = !_showVIPOnly);
              _filterAttendees();
            },
            isActive: _showVIPOnly,
            activeColor: const Color(0xFFFFD700),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: Icons.card_giftcard,
            label: 'Guest Pass',
            onTap: () {
              setState(() => _showGuestPassOnly = !_showGuestPassOnly);
              _filterAttendees();
            },
            isActive: _showGuestPassOnly,
            activeColor: const Color(0xFFE91E63),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isActive,
    Color activeColor = const Color(0xFF2979FF),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isActive
              ? activeColor.withValues(alpha: 0.15)
              : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isActive
                ? activeColor
                : Colors.white.withValues(alpha: 0.08),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? activeColor : const Color(0xFF9E9E9E),
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? activeColor
                    : const Color(0xFF9E9E9E),
                fontWeight: isActive
                    ? FontWeight.w600
                    : FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulkActionsBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2979FF).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            '${_selectedIds.length} selected',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const Spacer(),
          _buildBulkBtn(
              Icons.check_circle, 'Check In', _bulkCheckIn),
          const SizedBox(width: 8),
          _buildBulkBtn(
              Icons.star_rounded, 'VIP', _bulkMarkVIP),
          const SizedBox(width: 8),
          _buildBulkBtn(
              Icons.select_all, 'All', _selectAll),
        ],
      ),
    ).animate().slideY(begin: 0.5, duration: 250.ms).fadeIn();
  }

  Widget _buildBulkBtn(
      IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 14),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttendeeList() {
    if (_filteredAttendees.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_search,
              size: 72,
              color: Colors.white.withValues(alpha: 0.1),
            ),
            const SizedBox(height: 16),
            const Text(
              'No attendees found',
              style: TextStyle(
                color: Color(0xFF9E9E9E),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _clearAllFilters,
              child: const Text(
                'Clear Filters',
                style: TextStyle(color: Color(0xFF2979FF)),
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 300.ms);
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      itemCount: _filteredAttendees.length,
      itemBuilder: (context, index) {
        final attendee = _filteredAttendees[index];
        final isSelected = _selectedIds.contains(attendee.id);

        return AttendeeCard(
          attendee: attendee,
          isSelectionMode: _isSelectionMode,
          isSelected: isSelected,
          onTap: () {
            if (_isSelectionMode) {
              setState(() {
                if (isSelected) {
                  _selectedIds.remove(attendee.id);
                } else {
                  _selectedIds.add(attendee.id);
                }
              });
            } else {
              _showAttendeeDetails(attendee);
            }
          },
          onCheckInToggle: (a) => _toggleCheckIn(a),
          onVIPToggle: (a) => _toggleVIP(a),
        ).animate().fadeIn(
              duration: 250.ms,
              delay: Duration(milliseconds: 30 * index.clamp(0, 15)),
            );
      },
    );
  }

  Widget _buildExportFAB() {
    return FloatingActionButton.extended(
      onPressed: _exportCSV,
      backgroundColor: const Color(0xFF4CAF50),
      elevation: 8,
      icon: const Icon(Icons.file_download_rounded, color: Colors.white),
      label: const Text(
        'Export CSV',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ).animate(controller: _fabController).slideY(begin: 2).fadeIn();
  }

  // ─── Actions ──────────────────────────────────────────────

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => FilterBottomSheet(
        currentCheckInStatus: _filterCheckInStatus,
        currentTicketType: _filterTicketType,
        showVIPOnly: _showVIPOnly,
        showGuestPassOnly: _showGuestPassOnly,
        onApply: (status, ticketType, vipOnly, guestOnly) {
          setState(() {
            _filterCheckInStatus = status;
            _filterTicketType = ticketType;
            _showVIPOnly = vipOnly;
            _showGuestPassOnly = guestOnly;
          });
          _filterAttendees();
        },
      ),
    );
  }

  void _toggleCheckIn(Attendee attendee) {
    setState(() {
      final idx = _allAttendees.indexWhere((a) => a.id == attendee.id);
      if (idx != -1) {
        final checkedIn =
            attendee.checkInStatus == CheckInStatus.checkedIn;
        _allAttendees[idx] = attendee.copyWith(
          checkInStatus: checkedIn
              ? CheckInStatus.notCheckedIn
              : CheckInStatus.checkedIn,
          checkInTime: checkedIn ? null : DateTime.now(),
        );
      }
      _filteredAttendees = _applyFilters(_allAttendees);
    });
  }

  void _toggleVIP(Attendee attendee) {
    setState(() {
      final idx = _allAttendees.indexWhere((a) => a.id == attendee.id);
      if (idx != -1) {
        _allAttendees[idx] = attendee.copyWith(isVIP: !attendee.isVIP);
      }
      _filteredAttendees = _applyFilters(_allAttendees);
    });
  }

  void _showAttendeeDetails(Attendee attendee) async {
    final result = await Navigator.push<Attendee>(
      context,
      MaterialPageRoute(
        builder: (_) => AttendeeDetailsScreen(
          attendee: attendee,
          onCheckInToggle: _toggleCheckIn,
          onVIPToggle: _toggleVIP,
        ),
      ),
    );

    // If the detail screen returned an updated attendee, sync it
    if (result != null && mounted) {
      setState(() {
        final idx = _allAttendees.indexWhere((a) => a.id == result.id);
        if (idx != -1) _allAttendees[idx] = result;
        _filteredAttendees = _applyFilters(_allAttendees);
      });
    }
  }

  void _bulkCheckIn() {
    if (_selectedIds.isEmpty) return;
    setState(() {
      for (final id in _selectedIds) {
        final idx = _allAttendees.indexWhere((a) => a.id == id);
        if (idx != -1) {
          _allAttendees[idx] = _allAttendees[idx].copyWith(
            checkInStatus: CheckInStatus.checkedIn,
            checkInTime: DateTime.now(),
          );
        }
      }
      _selectedIds.clear();
      _isSelectionMode = false;
      _filteredAttendees = _applyFilters(_allAttendees);
    });
    _showSnack('✓ ${_selectedIds.length} attendees checked in',
        const Color(0xFF4CAF50));
  }

  void _bulkMarkVIP() {
    if (_selectedIds.isEmpty) return;
    final count = _selectedIds.length;
    setState(() {
      for (final id in _selectedIds) {
        final idx = _allAttendees.indexWhere((a) => a.id == id);
        if (idx != -1) {
          _allAttendees[idx] = _allAttendees[idx].copyWith(isVIP: true);
        }
      }
      _selectedIds.clear();
      _isSelectionMode = false;
      _filteredAttendees = _applyFilters(_allAttendees);
    });
    _showSnack('★ $count attendees marked as VIP',
        const Color(0xFFFFD700));
  }

  void _selectAll() {
    setState(() {
      if (_selectedIds.length == _filteredAttendees.length) {
        _selectedIds.clear();
      } else {
        _selectedIds.addAll(_filteredAttendees.map((a) => a.id));
      }
    });
  }

  void _exportCSV() {
    // Generate the CSV content (in a real app, save/share this)
    CSVExporter.attendeesToCSV(_filteredAttendees);
    _showSnack(
      '✓ CSV ready (${_filteredAttendees.length} attendees)',
      const Color(0xFF4CAF50),
      action: SnackBarAction(
        label: 'COPY',
        textColor: Colors.white,
        onPressed: () {
          // Could copy to clipboard in a real implementation
        },
      ),
    );
  }

  void _clearAllFilters() {
    setState(() {
      _filterCheckInStatus = null;
      _filterTicketType = null;
      _showVIPOnly = false;
      _showGuestPassOnly = false;
      _selectedEventFilter = 'All Events';
      _searchController.clear();
      _filteredAttendees = _applyFilters(_allAttendees);
    });
  }

  void _showSnack(String msg, Color color, {SnackBarAction? action}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        action: action,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fabController.dispose();
    super.dispose();
  }
}
