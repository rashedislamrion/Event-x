import 'package:flutter/material.dart';
import '../../models/attendee_model.dart';
import 'package:intl/intl.dart';

/// Full-detail screen for a single attendee.
class AttendeeDetailsScreen extends StatefulWidget {
  final Attendee attendee;
  final ValueChanged<Attendee>? onCheckInToggle;
  final ValueChanged<Attendee>? onVIPToggle;
  final ValueChanged<String?>? onNotesChanged;

  const AttendeeDetailsScreen({
    super.key,
    required this.attendee,
    this.onCheckInToggle,
    this.onVIPToggle,
    this.onNotesChanged,
  });

  @override
  State<AttendeeDetailsScreen> createState() => _AttendeeDetailsScreenState();
}

class _AttendeeDetailsScreenState extends State<AttendeeDetailsScreen> {
  late Attendee _attendee;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _attendee = widget.attendee;
    _notesController.text = _attendee.notes ?? '';
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  bool get _checkedIn => _attendee.checkInStatus == CheckInStatus.checkedIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildStatusCard(),
                const SizedBox(height: 20),
                _buildInfoSection(),
                const SizedBox(height: 20),
                _buildTicketSection(),
                const SizedBox(height: 20),
                _buildNotesSection(),
                const SizedBox(height: 20),
                _buildActionsSection(),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: const Color(0xFF0A0A0A),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios,
            color: Colors.white, size: 20),
        onPressed: () => Navigator.pop(context, _attendee),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _checkedIn
                  ? [
                      const Color(0xFF4CAF50).withValues(alpha: 0.4),
                      const Color(0xFF0A0A0A),
                    ]
                  : [
                      const Color(0xFF2979FF).withValues(alpha: 0.35),
                      const Color(0xFF0A0A0A),
                    ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Avatar circle
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _checkedIn
                        ? [
                            const Color(0xFF4CAF50),
                            const Color(0xFF2E7D32),
                          ]
                        : [
                            const Color(0xFF2979FF),
                            const Color(0xFF1565C0),
                          ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (_checkedIn
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFF2979FF))
                          .withValues(alpha: 0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _attendee.name[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _attendee.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_attendee.isVIP) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        '★ VIP',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    _attendee.ticketNumber,
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    final Color color =
        _checkedIn ? const Color(0xFF4CAF50) : const Color(0xFFFF9800);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            _checkedIn
                ? Icons.check_circle_rounded
                : Icons.schedule_rounded,
            color: color,
            size: 28,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _checkedIn ? 'Checked In' : 'Not Checked In',
                  style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (_checkedIn && _attendee.checkInTime != null)
                  Text(
                    'at ${DateFormat('MMM dd, h:mm a').format(_attendee.checkInTime!)}',
                    style: const TextStyle(
                      color: Color(0xFF9E9E9E),
                      fontSize: 12,
                    ),
                  )
                else
                  const Text(
                    'Tap the button below to check in',
                    style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _toggleCheckIn,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _checkedIn ? 'Undo' : 'Check In',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return _buildCard(
      title: 'Contact Info',
      icon: Icons.person_outline,
      iconColor: const Color(0xFF2979FF),
      children: [
        _buildInfoRow(Icons.phone, 'Phone', _attendee.phone),
        _buildInfoRow(Icons.email_outlined, 'Email', _attendee.email),
      ],
    );
  }

  Widget _buildTicketSection() {
    return _buildCard(
      title: 'Ticket Details',
      icon: Icons.confirmation_number_outlined,
      iconColor: const Color(0xFFFF9800),
      children: [
        _buildInfoRow(
            Icons.qr_code, 'Ticket No.', _attendee.ticketNumber),
        _buildInfoRow(Icons.category_outlined, 'Type', _attendee.ticketType),
        _buildInfoRow(Icons.event_seat_outlined, 'Seat', _attendee.seatNumber),
        _buildInfoRow(
            Icons.account_balance_wallet_outlined,
            'Paid',
            '৳${_attendee.amountPaid.toStringAsFixed(0)}'),
        _buildInfoRow(
          Icons.calendar_today_outlined,
          'Purchased',
          DateFormat('MMM dd, yyyy').format(_attendee.purchaseDate),
        ),
        _buildInfoRow(Icons.event_outlined, 'Event', _attendee.eventName),
      ],
    );
  }

  Widget _buildNotesSection() {
    return _buildCard(
      title: 'Notes',
      icon: Icons.note_outlined,
      iconColor: const Color(0xFF9C27B0),
      children: [
        TextField(
          controller: _notesController,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Add a note about this attendee...',
            hintStyle: const TextStyle(
                color: Color(0xFF616161), fontSize: 14),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.04),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  BorderSide(color: Colors.white.withValues(alpha: 0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  BorderSide(color: Colors.white.withValues(alpha: 0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF2979FF)),
            ),
          ),
          onChanged: (v) {
            widget.onNotesChanged?.call(v.isEmpty ? null : v);
          },
        ),
      ],
    );
  }

  Widget _buildActionsSection() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.star_rounded,
            label: _attendee.isVIP ? 'Remove VIP' : 'Mark as VIP',
            color: const Color(0xFFFFD700),
            filled: _attendee.isVIP,
            onTap: _toggleVIP,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            icon: Icons.share,
            label: 'Share',
            color: const Color(0xFF2979FF),
            filled: false,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Share functionality coming soon'),
                  backgroundColor: Color(0xFF2979FF),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 18),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Colors.white.withValues(alpha: 0.06), height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF616161), size: 16),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                  color: Color(0xFF9E9E9E), fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required bool filled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: filled ? color.withValues(alpha: 0.15) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: filled ? color : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: filled ? color : const Color(0xFF9E9E9E), size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: filled ? color : const Color(0xFF9E9E9E),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleCheckIn() {
    final updated = _attendee.copyWith(
      checkInStatus: _checkedIn
          ? CheckInStatus.notCheckedIn
          : CheckInStatus.checkedIn,
      checkInTime: _checkedIn ? null : DateTime.now(),
    );
    setState(() => _attendee = updated);
    widget.onCheckInToggle?.call(updated);
  }

  void _toggleVIP() {
    final updated = _attendee.copyWith(isVIP: !_attendee.isVIP);
    setState(() => _attendee = updated);
    widget.onVIPToggle?.call(updated);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          updated.isVIP
              ? '★ ${_attendee.name} marked as VIP'
              : '${_attendee.name} VIP status removed',
        ),
        backgroundColor: updated.isVIP
            ? const Color(0xFFFFD700)
            : const Color(0xFF9E9E9E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
