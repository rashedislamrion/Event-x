import 'package:flutter/material.dart';
import '../../../models/attendee_model.dart';
import 'package:intl/intl.dart';

/// Individual attendee card for the guest list screen.
/// Supports selection mode, check-in toggle, VIP toggle, and detail tap.
class AttendeeCard extends StatelessWidget {
  final Attendee attendee;
  final bool isSelectionMode;
  final bool isSelected;
  final VoidCallback onTap;
  final ValueChanged<Attendee> onCheckInToggle;
  final ValueChanged<Attendee> onVIPToggle;

  const AttendeeCard({
    super.key,
    required this.attendee,
    required this.isSelectionMode,
    required this.isSelected,
    required this.onTap,
    required this.onCheckInToggle,
    required this.onVIPToggle,
  });

  @override
  Widget build(BuildContext context) {
    final checkedIn = attendee.checkInStatus == CheckInStatus.checkedIn;
    final Color statusColor =
        checkedIn ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF2979FF).withValues(alpha: 0.12)
              : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF2979FF).withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.06),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Selection checkbox or avatar
              if (isSelectionMode)
                _buildCheckbox()
              else
                _buildAvatar(checkedIn),

              const SizedBox(width: 14),

              // Main info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + VIP badge row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            attendee.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (attendee.isVIP) _buildVIPBadge(),
                        if (attendee.isGuestPass) _buildGuestBadge(),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      attendee.phone,
                      style: const TextStyle(
                        color: Color(0xFF9E9E9E),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _buildTicketBadge(),
                        const SizedBox(width: 8),
                        _buildSeatBadge(),
                        const SizedBox(width: 8),
                        if (checkedIn && attendee.checkInTime != null)
                          Text(
                            'In ${DateFormat('h:mm a').format(attendee.checkInTime!)}',
                            style: const TextStyle(
                              color: Color(0xFF4CAF50),
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // Check-in toggle button
              if (!isSelectionMode)
                _buildCheckInButton(checkedIn, statusColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF2979FF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF2979FF)
              : Colors.white.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: isSelected
          ? const Icon(Icons.check, color: Colors.white, size: 16)
          : null,
    );
  }

  Widget _buildAvatar(bool checkedIn) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: checkedIn
              ? [
                  const Color(0xFF4CAF50).withValues(alpha: 0.25),
                  const Color(0xFF4CAF50).withValues(alpha: 0.1),
                ]
              : [
                  const Color(0xFF2979FF).withValues(alpha: 0.25),
                  const Color(0xFF2979FF).withValues(alpha: 0.1),
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: checkedIn
              ? const Color(0xFF4CAF50).withValues(alpha: 0.3)
              : const Color(0xFF2979FF).withValues(alpha: 0.3),
        ),
      ),
      child: Center(
        child: Text(
          attendee.name[0].toUpperCase(),
          style: TextStyle(
            color: checkedIn
                ? const Color(0xFF4CAF50)
                : const Color(0xFF2979FF),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildVIPBadge() {
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        'VIP',
        style: TextStyle(
          color: Colors.black,
          fontSize: 9,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildGuestBadge() {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFE91E63).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: const Color(0xFFE91E63).withValues(alpha: 0.4),
        ),
      ),
      child: const Text(
        'GUEST',
        style: TextStyle(
          color: Color(0xFFE91E63),
          fontSize: 9,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTicketBadge() {
    final Color typeColor = _ticketTypeColor(attendee.ticketType);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: typeColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: typeColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        attendee.ticketType,
        style: TextStyle(
          color: typeColor,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildSeatBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        attendee.seatNumber,
        style: const TextStyle(
          color: Color(0xFF9E9E9E),
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCheckInButton(bool checkedIn, Color statusColor) {
    return GestureDetector(
      onTap: () => onCheckInToggle(attendee),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: checkedIn
              ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: checkedIn
                ? const Color(0xFF4CAF50).withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Icon(
          checkedIn ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
          color: statusColor,
          size: 22,
        ),
      ),
    );
  }

  Color _ticketTypeColor(String type) {
    switch (type) {
      case 'VIP':
        return const Color(0xFFFFD700);
      case 'Premium':
        return const Color(0xFFE91E63);
      case 'Student':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFF2979FF);
    }
  }
}
