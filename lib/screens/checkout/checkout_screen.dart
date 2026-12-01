import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../models/booking_data.dart';
import 'widgets/timer_badge.dart';
import 'widgets/payment_card.dart';
import '../order_summary/order_summary_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final BookingData bookingData;

  const CheckoutScreen({super.key, required this.bookingData});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late BookingData _currentBooking;

  @override
  void initState() {
    super.initState();
    _currentBooking = widget.bookingData;
  }

  void _onPaymentMethodChanged(PaymentMethod method) {
    setState(() {
      _currentBooking = _currentBooking.copyWith(selectedPayment: method);
    });
  }

  Future<bool> _showConfirmationDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Cancel booking?',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Your selected seats will be released. Are you sure you want to cancel?',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No', style: TextStyle(color: Color(0xFF00BCD4))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Yes, Cancel',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          final shouldPop = await _showConfirmationDialog();
          if (shouldPop == true && context.mounted) {
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        body: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    _buildCircularButton(
                      icon: Icons.arrow_back,
                      onTap: () async {
                        if (await _showConfirmationDialog() &&
                            context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      'Checkout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    TimerBadge(
                      initialSeconds: 300,
                      onTimerExpired: () {
                        _showExpiryDialog();
                      },
                      onTimerTick: (seconds) {
                        if (seconds == 60) {
                          _showWarningSnackbar();
                        }
                      },
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ticket Info Card
                      _buildTicketInfoCard(),

                      // Payment Method Section
                      const Padding(
                        padding: EdgeInsets.only(top: 32, left: 16, right: 16),
                        child: Text(
                          'PAYMENT METHOD',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Column(
                          children: [
                            PaymentCard(
                              method: PaymentMethod.bkash,
                              isSelected:
                                  _currentBooking.selectedPayment ==
                                  PaymentMethod.bkash,
                              onTap: () =>
                                  _onPaymentMethodChanged(PaymentMethod.bkash),
                              name: 'bKash',
                              iconPath:
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_x_2WnI6Xm_U7YyG9Y_T_W_8wZzY1y9YyGg&s',
                            ),
                            PaymentCard(
                              method: PaymentMethod.nagad,
                              isSelected:
                                  _currentBooking.selectedPayment ==
                                  PaymentMethod.nagad,
                              onTap: () =>
                                  _onPaymentMethodChanged(PaymentMethod.nagad),
                              name: 'Nagad',
                              iconPath:
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQz_9zY_I-Y_Y_yY_yY_yY_yY_yY_yY_yY_yY&s',
                            ),
                            PaymentCard(
                              method: PaymentMethod.visaCard,
                              isSelected:
                                  _currentBooking.selectedPayment ==
                                  PaymentMethod.visaCard,
                              onTap: () => _onPaymentMethodChanged(
                                PaymentMethod.visaCard,
                              ),
                              name: 'Visa Card',
                              iconPath:
                                  'https://c8.alamy.com/comp/2HABF4F/card-visa-logo-brand-payment-system-v-editorial-isolated-round-icon-sign-web-vector-2HABF4F.jpg',
                            ),
                          ],
                        ),
                      ),

                      // Split Bill Option
                      _buildSplitBillOption(),
                      const SizedBox(height: 140), // Space for bottom bar
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomSheet: _buildBottomBar(),
      ),
    );
  }

  void _showExpiryDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: const Text(
          'Time expired',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Your session has timed out. Please try booking again.',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Back to seat selection
            },
            child: const Text('OK', style: TextStyle(color: Color(0xFF00BCD4))),
          ),
        ],
      ),
    );
  }

  void _showWarningSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Hurry up! Only 1 minute left to complete booking.'),
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 3),
      ),
    );
  }

  Widget _buildCircularButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1A),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }

  Widget _buildTicketInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              _currentBooking.event.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _currentBooking.event.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${_currentBooking.selectedSeats.length} Tickets • Row ${_currentBooking.selectedSeats.firstOrNull?.row != null ? String.fromCharCode(65 + _currentBooking.selectedSeats.first.row) : "B"}',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            '৳${_currentBooking.subtotal.toInt()}',
            style: const TextStyle(
              color: Color(0xFF00BCD4),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSplitBillOption() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF00BCD4).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.people_outline,
              color: Color(0xFF00BCD4),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Split Bill',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Share cost with friends',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Switch(
            value: _currentBooking.splitBill,
            onChanged: (value) {
              setState(() {
                _currentBooking = _currentBooking.copyWith(splitBill: value);
              });
              if (value) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Coming soon')));
              }
            },
            activeTrackColor: const Color(0xFF00BCD4),
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return Colors.white;
              }
              return Colors.grey.shade400;
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        border: Border(top: BorderSide(color: Color(0xFF1A1A1A))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(
                'BDT ${_currentBooking.totalAmount.toInt()}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6B6B).withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                final user = Provider.of<UserProvider>(context, listen: false).currentUser;
                
                if (user != null && user.isNIDVerified && !user.canPurchaseTickets) {
                  _showPurchaseLimitDialog();
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OrderSummaryScreen(bookingData: _currentBooking),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Pay Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPurchaseLimitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            const Icon(Icons.warning, color: Color(0xFFFF9800)),
            const SizedBox(width: 12),
            const Text(
              'Purchase Limit Reached',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
        content: const Text(
          'You have reached your purchase limit of 2 tickets for verified NID users. This policy ensures fair ticket distribution and prevents scalping.',
          style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFF2979FF))),
          ),
        ],
      ),
    );
  }
}
