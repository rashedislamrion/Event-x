import 'package:flutter/material.dart';
import '../../../models/booking_data.dart';

class PaymentBreakdown extends StatelessWidget {
  final BookingData bookingData;

  const PaymentBreakdown({super.key, required this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildRow('Subtotal', '৳${bookingData.subtotal.toInt()}'),
          const SizedBox(height: 16),
          _buildRow('Service Fee (5%)', '৳${bookingData.serviceFee.toInt()}'),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: Color(0xFF2A2A2A), height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '৳${bookingData.totalAmount.toInt()}',
                style: const TextStyle(
                  color: Color(0xFF00BCD4),
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 15),
        ),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 15)),
      ],
    );
  }
}
