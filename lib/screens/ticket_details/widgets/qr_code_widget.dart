import 'package:flutter/material.dart';

class QRCodeWidget extends StatelessWidget {
  final String qrData;
  final double size;

  const QRCodeWidget({super.key, required this.qrData, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        // Placeholder for QR Code: grey checkerboard pattern
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 10,
          ),
          itemCount: 100,
          itemBuilder: (context, index) {
            final isDark =
                (index % 2 == 0 && (index / 10).floor() % 2 == 0) ||
                (index % 2 != 0 && (index / 10).floor() % 2 != 0);
            return Container(
              color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
            );
          },
        ),
      ),
    );
  }
}
