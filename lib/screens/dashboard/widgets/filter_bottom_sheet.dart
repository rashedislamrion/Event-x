import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../models/attendee_model.dart';

/// Bottom sheet for advanced attendee filtering.
class FilterBottomSheet extends StatefulWidget {
  final CheckInStatus? currentCheckInStatus;
  final String? currentTicketType;
  final bool showVIPOnly;
  final bool showGuestPassOnly;
  final void Function(
    CheckInStatus?,
    String?,
    bool vipOnly,
    bool guestPassOnly,
  ) onApply;

  const FilterBottomSheet({
    super.key,
    this.currentCheckInStatus,
    this.currentTicketType,
    required this.showVIPOnly,
    required this.showGuestPassOnly,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late CheckInStatus? _checkInStatus;
  late String? _ticketType;
  late bool _vipOnly;
  late bool _guestPassOnly;

  final List<String> _ticketTypes = [
    'VIP',
    'Premium',
    'Regular',
    'Student',
  ];

  @override
  void initState() {
    super.initState();
    _checkInStatus = widget.currentCheckInStatus;
    _ticketType = widget.currentTicketType;
    _vipOnly = widget.showVIPOnly;
    _guestPassOnly = widget.showGuestPassOnly;
  }

  bool get _hasFilters =>
      _checkInStatus != null ||
      _ticketType != null ||
      _vipOnly ||
      _guestPassOnly;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF121212).withValues(alpha: 0.95),
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter Attendees',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_hasFilters)
                        TextButton(
                          onPressed: _clearAll,
                          child: const Text(
                            'Clear All',
                            style: TextStyle(
                              color: Color(0xFFE91E63),
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Check-in status
                  _buildSectionLabel('Check-in Status'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildStatusChip(null, 'All'),
                      const SizedBox(width: 8),
                      _buildStatusChip(
                          CheckInStatus.checkedIn, '✓ Checked In'),
                      const SizedBox(width: 8),
                      _buildStatusChip(
                          CheckInStatus.notCheckedIn, '○ Pending'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Ticket type
                  _buildSectionLabel('Ticket Type'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTypeChip(null, 'All Types'),
                      ..._ticketTypes.map((t) => _buildTypeChip(t, t)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Toggle filters
                  _buildSectionLabel('Special Filters'),
                  const SizedBox(height: 10),
                  _buildToggleTile(
                    icon: Icons.star_rounded,
                    iconColor: const Color(0xFFFFD700),
                    label: 'VIP Only',
                    subtitle: 'Show only VIP attendees',
                    value: _vipOnly,
                    onChanged: (v) => setState(() => _vipOnly = v),
                  ),
                  const SizedBox(height: 8),
                  _buildToggleTile(
                    icon: Icons.card_giftcard,
                    iconColor: const Color(0xFFE91E63),
                    label: 'Guest Pass Only',
                    subtitle: 'Show only guest pass holders',
                    value: _guestPassOnly,
                    onChanged: (v) => setState(() => _guestPassOnly = v),
                  ),
                  const SizedBox(height: 24),

                  // Apply button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFF2979FF).withValues(alpha: 0.35),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: TextButton(
                        onPressed: _apply,
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Apply Filters',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF9E9E9E),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildStatusChip(CheckInStatus? status, String label) {
    final isSelected = _checkInStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _checkInStatus = status),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF2979FF)
              : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2979FF)
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF9E9E9E),
            fontSize: 13,
            fontWeight:
                isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTypeChip(String? type, String label) {
    final isSelected = _ticketType == type;
    Color chipColor = const Color(0xFF2979FF);
    if (type == 'VIP') chipColor = const Color(0xFFFFD700);
    if (type == 'Premium') chipColor = const Color(0xFFE91E63);
    if (type == 'Student') chipColor = const Color(0xFF4CAF50);

    return GestureDetector(
      onTap: () => setState(() => _ticketType = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? chipColor.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? chipColor
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? chipColor : const Color(0xFF9E9E9E),
            fontSize: 13,
            fontWeight:
                isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: value
            ? iconColor.withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value
              ? iconColor.withValues(alpha: 0.25)
              : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF9E9E9E),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: iconColor.withValues(alpha: 0.4),
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return iconColor;
              }
              return Colors.white.withValues(alpha: 0.6);
            }),
            trackColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return iconColor.withValues(alpha: 0.25);
              }
              return Colors.white.withValues(alpha: 0.1);
            }),
          ),
        ],
      ),
    );
  }

  void _clearAll() {
    setState(() {
      _checkInStatus = null;
      _ticketType = null;
      _vipOnly = false;
      _guestPassOnly = false;
    });
  }

  void _apply() {
    widget.onApply(_checkInStatus, _ticketType, _vipOnly, _guestPassOnly);
    Navigator.pop(context);
  }
}
