import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screen_brightness/screen_brightness.dart';

class EnhancedQRScreen extends StatefulWidget {
  final String ticketId;
  final String eventName;
  final String seatNumber;
  
  const EnhancedQRScreen({
    super.key,
    required this.ticketId,
    required this.eventName,
    required this.seatNumber,
  });
  
  @override
  State<EnhancedQRScreen> createState() => _EnhancedQRScreenState();
}

class _EnhancedQRScreenState extends State<EnhancedQRScreen> 
    with SingleTickerProviderStateMixin {
  int _secondsRemaining = 30;
  Timer? _countdownTimer;
  String _currentQRData = '';
  int _rotationCount = 0;
  
  late AnimationController _refreshController;
  late Animation<double> _refreshAnimation;
  
  double? _originalBrightness;
  
  @override
  void initState() {
    super.initState();
    _generateQRData();
    _startCountdown();
    _setupRefreshAnimation();
    _boostBrightness();
  }
  
  void _setupRefreshAnimation() {
    _refreshController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _refreshAnimation = CurvedAnimation(
      parent: _refreshController,
      curve: Curves.elasticOut,
    );
  }
  
  void _generateQRData() {
    // Generate TOTP-style QR data (mock implementation)
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final token = (timestamp ~/ 30000); // Changes every 30 seconds
    
    setState(() {
      _currentQRData = 'EVENTX:${widget.ticketId}:$token';
      _rotationCount++;
    });
  }
  
  void _startCountdown() {
    _secondsRemaining = 30;
    _countdownTimer?.cancel();
    
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _secondsRemaining--;
      });
      
      if (_secondsRemaining <= 0) {
        _refreshQRCode();
      }
    });
  }
  
  void _refreshQRCode() {
    _refreshController.forward(from: 0);
    _generateQRData();
    _startCountdown();
    
    HapticFeedback.mediumImpact();
  }
  
  Future<void> _boostBrightness() async {
    try {
      _originalBrightness = await ScreenBrightness().current;
      await ScreenBrightness().setScreenBrightness(1.0);
    } catch (e) {
      debugPrint('Brightness boost failed: $e');
    }
  }
  
  Future<void> _restoreBrightness() async {
    if (_originalBrightness != null) {
      try {
        await ScreenBrightness().setScreenBrightness(_originalBrightness!);
      } catch (e) {
        debugPrint('Brightness restore failed: $e');
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) {
          await _restoreBrightness();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0A0A),
          title: const Text('Event Ticket'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              await _restoreBrightness();
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ),
        body: Column(
          children: [
            _buildSecurityWarning(),
            Expanded(
              child: Center(
                child: _buildQRSection(),
              ),
            ),
            _buildTicketInfo(),
            _buildCountdownTimer(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSecurityWarning() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFE91E63).withValues(alpha: 0.2), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE91E63).withValues(alpha: 0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.security, color: Color(0xFFE91E63), size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Security Notice',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Don\'t share screenshots. QR changes every 30s.',
                  style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildQRSection() {
    return RotationTransition(
      turns: _refreshAnimation,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2979FF).withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: QrImageView(
          data: _currentQRData,
          version: QrVersions.auto,
          size: 250,
          backgroundColor: Colors.white,
          eyeStyle: const QrEyeStyle(
            eyeShape: QrEyeShape.square,
            color: Colors.black,
          ),
          dataModuleStyle: const QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
  
  Widget _buildTicketInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          _buildInfoRow('Event', widget.eventName),
          const SizedBox(height: 12),
          _buildInfoRow('Seat', widget.seatNumber),
          const SizedBox(height: 12),
          _buildInfoRow('Ticket ID', widget.ticketId),
          const SizedBox(height: 12),
          _buildInfoRow('Rotations', '#$_rotationCount'),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
  
  Widget _buildCountdownTimer() {
    final progress = _secondsRemaining / 30;
    final color = _secondsRemaining <= 5 ? const Color(0xFFE91E63) : const Color(0xFF2979FF);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Code expires in',
                style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
              ),
              Row(
                children: [
                  Icon(Icons.timer, color: color, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    '${_secondsRemaining}s',
                    style: TextStyle(
                      color: color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withValues(alpha: 0.6)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: _refreshQRCode,
            icon: const Icon(Icons.refresh, size: 20),
            label: const Text('Refresh Now'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF2979FF),
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _countdownTimer?.cancel();
    _refreshController.dispose();
    _restoreBrightness();
    super.dispose();
  }
}
