import 'package:flutter/material.dart';
import 'dart:ui';

class ListForResaleScreen extends StatefulWidget {
  final String ticketId;
  final String eventName;
  final double originalPrice;
  
  const ListForResaleScreen({
    super.key,
    required this.ticketId,
    required this.eventName,
    required this.originalPrice,
  });
  
  @override
  State<ListForResaleScreen> createState() => _ListForResaleScreenState();
}

class _ListForResaleScreenState extends State<ListForResaleScreen> {
  final TextEditingController _priceController = TextEditingController();
  double _resalePrice = 0;
  double _commission = 0;
  double _youReceive = 0;
  
  @override
  void initState() {
    super.initState();
    _priceController.text = widget.originalPrice.toStringAsFixed(0);
    _calculateFees();
    _priceController.addListener(_calculateFees);
  }
  
  void _calculateFees() {
    setState(() {
      _resalePrice = double.tryParse(_priceController.text) ?? 0;
      _commission = _resalePrice * 0.10;
      _youReceive = _resalePrice - _commission;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('List Ticket for Resale'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEventInfo(),
            const SizedBox(height: 24),
            _buildPriceInput(),
            const SizedBox(height: 24),
            _buildCommissionCalculator(),
            const SizedBox(height: 24),
            _buildTermsInfo(),
            const SizedBox(height: 32),
            _buildListButton(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildEventInfo() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.eventName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Original Price: ৳${widget.originalPrice.toStringAsFixed(0)}',
                style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildPriceInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Resale Price',
          style: TextStyle(
            color: Color(0xFF9E9E9E),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: TextField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.currency_exchange, color: Color(0xFF2979FF)),
                  prefixText: '৳ ',
                  prefixStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  hintText: 'Enter price',
                  hintStyle: TextStyle(color: Color(0xFF616161)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildCommissionCalculator() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color(0xFF2979FF).withValues(alpha: 0.2), Colors.transparent],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF2979FF).withValues(alpha: 0.3)),
          ),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.calculate, color: Color(0xFF2979FF)),
                  SizedBox(width: 12),
                  Text(
                    'Fee Breakdown',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildFeeRow('Listing Price', _resalePrice),
              _buildFeeRow('Platform Fee (10%)', _commission, isNegative: true),
              const Divider(color: Color(0xFF2A2A2A)),
              _buildFeeRow('You Receive', _youReceive, isBold: true, isPositive: true),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFeeRow(String label, double amount, {bool isBold = false, bool isNegative = false, bool isPositive = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: const Color(0xFF9E9E9E),
              fontSize: isBold ? 16 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '${isNegative ? '-' : ''}৳${amount.toStringAsFixed(0)}',
            style: TextStyle(
              color: isPositive 
                  ? const Color(0xFF4CAF50) 
                  : isNegative 
                      ? const Color(0xFFE91E63) 
                      : isBold 
                          ? Colors.white 
                          : const Color(0xFF9E9E9E),
              fontSize: isBold ? 18 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTermsInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.info_outline, color: Color(0xFFFF9800), size: 20),
              SizedBox(width: 8),
              Text(
                'Terms & Conditions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTermItem('10% platform commission applied'),
          _buildTermItem('Ticket will be delisted once sold'),
          _buildTermItem('You can cancel listing anytime'),
          _buildTermItem('Buyer gets original ticket after payment'),
        ],
      ),
    );
  }
  
  Widget _buildTermItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: Color(0xFF9E9E9E))),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildListButton() {
    final isValid = _resalePrice > 0;
    
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: isValid
            ? const LinearGradient(colors: [Color(0xFF2979FF), Color(0xFF1565C0)])
            : null,
        color: isValid ? null : const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(28),
        boxShadow: isValid
            ? [
                BoxShadow(
                  color: const Color(0xFF2979FF).withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isValid ? _listTicket : null,
          borderRadius: BorderRadius.circular(28),
          child: Center(
            child: Text(
              'List Ticket for Sale',
              style: TextStyle(
                color: isValid ? Colors.white : const Color(0xFF616161),
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  void _listTicket() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4CAF50), Color(0xFF388E3C)],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 20),
            const Text(
              'Ticket Listed!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your ticket is now available in the resale market',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Done', style: TextStyle(color: Color(0xFF4CAF50))),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }
}
