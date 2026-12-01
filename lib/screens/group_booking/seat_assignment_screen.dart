import 'package:flutter/material.dart';
import 'dart:ui';
import '../../models/group_booking_model.dart';
import 'split_bill_summary_screen.dart';

class SeatAssignmentScreen extends StatefulWidget {
  final List<dynamic> selectedSeats;
  final List<Friend> selectedFriends;
  final String eventName;
  final double seatPrice;
  
  const SeatAssignmentScreen({
    super.key,
    required this.selectedSeats,
    required this.selectedFriends,
    required this.eventName,
    required this.seatPrice,
  });
  
  @override
  State<SeatAssignmentScreen> createState() => _SeatAssignmentScreenState();
}

class _SeatAssignmentScreenState extends State<SeatAssignmentScreen> {
  final Map<String, Friend?> _seatAssignments = {};
  
  @override
  void initState() {
    super.initState();
    // Initialize assignments
    for (var seat in widget.selectedSeats) {
      _seatAssignments[seat.toString()] = null;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final assignedCount = _seatAssignments.values.where((f) => f != null).length;
    final canContinue = assignedCount == widget.selectedSeats.length;
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('Assign Seats', style: TextStyle(color: Colors.white)),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildProgressCard(assignedCount),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.selectedSeats.length,
              itemBuilder: (context, index) {
                final seat = widget.selectedSeats[index];
                final assignedFriend = _seatAssignments[seat.toString()];
                
                return _buildSeatCard(seat, assignedFriend, index);
              },
            ),
          ),
          _buildContinueButton(canContinue),
        ],
      ),
    );
  }
  
  Widget _buildProgressCard(int assignedCount) {
    return Container(
      margin: const EdgeInsets.all(16),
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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Seat Assignment Progress',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$assignedCount/${widget.selectedSeats.length}',
                style: TextStyle(
                  color: assignedCount == widget.selectedSeats.length
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFFFF9800),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: assignedCount / widget.selectedSeats.length,
              backgroundColor: const Color(0xFF2A2A2A),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2979FF)),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSeatCard(dynamic seat, Friend? assignedFriend, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: assignedFriend != null
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                  : const Color(0xFF1A1A1A).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: assignedFriend != null
                    ? const Color(0xFF4CAF50)
                    : Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2979FF).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.event_seat, color: Color(0xFF2979FF)),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Seat ${seat.row}${seat.number}', // Assuming seat object has row and number
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '৳${widget.seatPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: Color(0xFF9E9E9E),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => _showFriendPicker(seat),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            if (assignedFriend != null) ...[
                              Text(
                                assignedFriend.avatar ?? '👤',
                                style: const TextStyle(fontSize: 20),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      assignedFriend.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      assignedFriend.phone,
                                      style: const TextStyle(
                                        color: Color(0xFF9E9E9E),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.check_circle, color: Color(0xFF4CAF50)),
                            ] else ...[
                              const Icon(Icons.person_add, color: Color(0xFF9E9E9E)),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Text(
                                  'Assign to friend',
                                  style: TextStyle(
                                    color: Color(0xFF9E9E9E),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const Icon(Icons.arrow_forward_ios, 
                                  color: Color(0xFF616161), size: 16),
                            ],
                          ],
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
    );
  }
  
  void _showFriendPicker(dynamic seat) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1A1A1A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF616161),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Assign Seat ${seat.row}${seat.number}', // use formatted representation
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.selectedFriends.length,
                  itemBuilder: (context, index) {
                    final friend = widget.selectedFriends[index];
                    final isAssigned = _seatAssignments.values.contains(friend);
                    
                    return ListTile(
                      leading: Text(friend.avatar ?? '👤', 
                                    style: const TextStyle(fontSize: 24)),
                      title: Text(
                        friend.name,
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        friend.phone,
                        style: const TextStyle(color: Color(0xFF9E9E9E)),
                      ),
                      trailing: isAssigned
                          ? const Icon(Icons.check, color: Color(0xFF4CAF50))
                          : null,
                      enabled: !isAssigned,
                      onTap: isAssigned
                          ? null
                          : () {
                              setState(() {
                                _seatAssignments[seat.toString()] = friend;
                              });
                              Navigator.pop(context);
                            },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildContinueButton(bool canContinue) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0D),
        border: Border(
          top: BorderSide(color: Color(0xFF1E1E1E)),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: canContinue
              ? const LinearGradient(
                  colors: [Color(0xFF4CAF50), Color(0xFF388E3C)],
                )
              : null,
          color: canContinue ? null : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(28),
          boxShadow: canContinue
              ? [
                  BoxShadow(
                    color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canContinue
                ? () {
                    // Convert to SeatAssignment list
                    final assignments = _seatAssignments.entries
                        .where((e) => e.value != null)
                        .map((e) => SeatAssignment(
                              seatId: e.key,
                              friend: e.value!,
                              price: widget.seatPrice,
                            ))
                        .toList();
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SplitBillSummaryScreen(
                          assignments: assignments,
                          eventName: widget.eventName,
                        ),
                      ),
                    );
                  }
                : null,
            borderRadius: BorderRadius.circular(28),
            child: Center(
              child: Text(
                canContinue ? 'Review & Send Invites' : 'Assign All Seats',
                style: TextStyle(
                  color: canContinue ? Colors.white : const Color(0xFF616161),
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
