import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/app_user.dart';
import '../../../providers/user_provider.dart';
import 'nid_upload_screen.dart';

class NIDVerificationScreen extends StatefulWidget {
  const NIDVerificationScreen({super.key});

  @override
  State<NIDVerificationScreen> createState() => _NIDVerificationScreenState();
}

class _NIDVerificationScreenState extends State<NIDVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('NID Verification'),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildInfoCard(),
            const SizedBox(height: 24),
            _buildStatusCard(user),
            const SizedBox(height: 24),
            if (user == null || !user.isNIDVerified) _buildUploadButton(),
            if (user != null && user.isNIDVerified) _buildVerifiedInfo(user),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2979FF).withValues(alpha: 0.1),
                Colors.transparent,
              ],
            ),
          ),
          child: Column(
            children: [
              const Icon(Icons.credit_card, size: 64, color: Color(0xFF2979FF)),
              const SizedBox(height: 16),
              const Text(
                'National ID Verification',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Verify your identity to prevent ticket scalping and ensure fair distribution',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF9E9E9E),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              _buildBenefitRow('2 ticket purchase limit'),
              const SizedBox(height: 8),
              _buildBenefitRow('Fair distribution'),
              const SizedBox(height: 8),
              _buildBenefitRow('Secure & private'),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildBenefitRow(String text) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
        ),
      ],
    );
  }
  
  Widget _buildStatusCard(AppUser? user) {
    final isVerified = user?.isNIDVerified ?? false;
    final count = user?.ticketsPurchasedCount ?? 0;
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Verification Status',
                style: TextStyle(
                  color: Color(0xFF9E9E9E),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isVerified 
                      ? const Color(0xFF4CAF50).withValues(alpha: 0.2)
                      : const Color(0xFFFF9800).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isVerified ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isVerified ? Icons.verified : Icons.pending,
                      size: 16,
                      color: isVerified ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      user?.verificationStatus ?? 'Unverified',
                      style: TextStyle(
                        color: isVerified ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: Color(0xFF2A2A2A)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tickets Purchased',
                    style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
                  ),
                  Text(
                    '$count / ${isVerified ? "2" : "∞"}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              if (isVerified && count >= 2) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE91E63).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE91E63)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning, color: Color(0xFFE91E63), size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Purchase limit reached',
                          style: TextStyle(
                            color: Color(0xFFE91E63),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildUploadButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2979FF).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NIDUploadScreen(),
              ),
            );
          },
          borderRadius: BorderRadius.circular(28),
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.upload_file, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Upload NID',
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
    );
  }
  
  Widget _buildVerifiedInfo(AppUser user) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF4CAF50)),
          ),
          child: Column(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 48),
              const SizedBox(height: 12),
              const Text(
                'NID Verified',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Name: ${user.nidName ?? "N/A"}',
                style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
              Text(
                'NID: ${user.nidNumber?.substring(0, 4) ?? ""}****',
                style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
