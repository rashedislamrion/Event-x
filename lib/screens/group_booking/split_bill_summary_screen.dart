import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import '../../models/group_booking_model.dart';
import 'payment_tracker_screen.dart';

class SplitBillSummaryScreen extends StatefulWidget {
  final List<SeatAssignment> assignments;
  final String eventName;
  
  const SplitBillSummaryScreen({
    super.key,
    required this.assignments,
    required this.eventName,
  });
  
  @override
  State<SplitBillSummaryScreen> createState() => _SplitBillSummaryScreenState();
}

class _SplitBillSummaryScreenState extends State<SplitBillSummaryScreen> {
  double get totalAmount => 
      widget.assignments.fold(0, (sum, a) => sum + a.price);
  
  Future<void> _sendWhatsAppInvite(SeatAssignment assignment) async {
    final message = '''
🎉 *Event Invitation*

You've been invited to: *${widget.eventName}*

📍 Seat: ${assignment.seatId.replaceAll(RegExp(r'Seat\(id: |\)'), '')}
💰 Amount: ৳${assignment.price.toStringAsFixed(0)}

Pay now to confirm your seat:
[Payment Link - Demo Mode]

Powered by Event-X
    ''';
    
    final phone = assignment.friend.phone.replaceAll('+', '').replaceAll(' ', '');
    final url = 'whatsapp://send?phone=$phone&text=${Uri.encodeComponent(message)}';
    
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
      
      // Mark as sent
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✓ Invite sent to ${assignment.friend.name}'),
            backgroundColor: const Color(0xFF4CAF50),
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('WhatsApp not installed'),
            backgroundColor: Color(0xFFE91E63),
          ),
        );
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('Split Bill Summary', style: TextStyle(color: Colors.white)),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          _buildTotalCard(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.assignments.length,
              itemBuilder: (context, index) {
                return _buildAssignmentCard(widget.assignments[index]);
              },
            ),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }
  
  Widget _buildTotalCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2979FF),
            Color(0xFF1565C0),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2979FF).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Total Amount',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '৳${totalAmount.toStringAsFixed(0)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Split among ${widget.assignments.length} friends',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAssignmentCard(SeatAssignment assignment) {
    final isPaid = assignment.paymentStatus == PaymentStatus.paid;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isPaid
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                  : const Color(0xFF1A1A1A).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isPaid
                    ? const Color(0xFF4CAF50)
                    : Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isPaid
                          ? [const Color(0xFF4CAF50), const Color(0xFF388E3C)]
                          : [const Color(0xFF2979FF), const Color(0xFF1565C0)],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      assignment.friend.avatar ?? '👤',
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        assignment.friend.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.event_seat, 
                              color: Color(0xFF9E9E9E), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Seat ${assignment.seatId.replaceAll(RegExp(r'Seat\(id: |\)'), '')}',
                            style: const TextStyle(
                              color: Color(0xFF9E9E9E),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '৳${assignment.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isPaid
                            ? const Color(0xFF4CAF50).withValues(alpha: 0.2)
                            : const Color(0xFFFF9800).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isPaid ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
                        ),
                      ),
                      child: Text(
                        isPaid ? 'Paid' : 'Pending',
                        style: TextStyle(
                          color: isPaid ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF25D366)),
                  onPressed: () => _sendWhatsAppInvite(assignment),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0D),
        border: Border(
          top: BorderSide(color: Color(0xFF1E1E1E)),
        ),
      ),
      child: Column(
        children: [
          // Send All Invites
          Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF25D366), Color(0xFF128C7E)],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF25D366).withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () async {
                  for (var assignment in widget.assignments) {
                    await _sendWhatsAppInvite(assignment);
                    await Future.delayed(const Duration(milliseconds: 500));
                  }
                },
                borderRadius: BorderRadius.circular(28),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Send All WhatsApp Invites',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Track Payments
          Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentTrackerScreen(
                        assignments: widget.assignments,
                        eventName: widget.eventName,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(28),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.track_changes, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Track Payments',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
