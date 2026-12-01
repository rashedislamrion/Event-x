import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

/// Step 4 — Seat layout upload and advanced seat map toggle
class SeatLayoutStep extends StatefulWidget {
  final Map<String, dynamic> formData;
  final Function(Map<String, dynamic>) onUpdate;

  const SeatLayoutStep({super.key, required this.formData, required this.onUpdate});

  @override
  State<SeatLayoutStep> createState() => _SeatLayoutStepState();
}

class _SeatLayoutStepState extends State<SeatLayoutStep> {
  final ImagePicker _picker = ImagePicker();
  String? get _layoutPath => widget.formData['seatLayoutPath'] as String?;
  bool get _useAdvanced => widget.formData['usesAdvancedSeatMap'] == true;

  Future<void> _pickLayout() async {
    try {
      final XFile? img = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 2048, maxHeight: 2048, imageQuality: 90);
      if (img != null) {
        widget.onUpdate({'seatLayoutPath': img.path});
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not pick image: $e'), backgroundColor: const Color(0xFFE91E63)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Seat Layout', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Configure seating for your venue (optional)', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        const SizedBox(height: 24),

        // Upload area
        _uploadArea(),
        const SizedBox(height: 24),

        // Advanced seat map toggle
        _advancedToggle(),
        const SizedBox(height: 20),

        // Info cards
        _infoCard(Icons.info_outline, const Color(0xFF2979FF), 'Seat Layout Tips',
          'Upload a venue floor plan or seating chart. Supported formats: JPG, PNG. The layout helps attendees choose their preferred seats.'),
        const SizedBox(height: 12),
        _infoCard(Icons.grid_view_rounded, const Color(0xFF4CAF50), 'Advanced Seat Map',
          'Enable the advanced seat map for large venues (50k+ seats). This uses high-performance rendering with zoom and pan controls.'),
        const SizedBox(height: 12),
        _infoCard(Icons.skip_next_rounded, const Color(0xFFFF9800), 'Skip This Step',
          'Seat layout is optional. You can add or modify it later from your event management dashboard.'),
        const SizedBox(height: 32),
      ]),
    );
  }

  Widget _uploadArea() {
    return GestureDetector(
      onTap: _pickLayout,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08), width: 1.5),
            ),
            child: _layoutPath != null ? _previewLayout() : _emptyLayout(),
          ),
        ),
      ),
    );
  }

  Widget _previewLayout() {
    return Stack(fit: StackFit.expand, children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.file(File(_layoutPath!), fit: BoxFit.cover),
      ),
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)]),
        ),
      ),
      Positioned(bottom: 12, left: 12, right: 12, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Row(children: [
          Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 18),
          SizedBox(width: 8),
          Text('Layout uploaded', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
        ]),
        Row(children: [
          _actionChip('Change', Icons.edit, const Color(0xFF2979FF), _pickLayout),
          const SizedBox(width: 8),
          _actionChip('Remove', Icons.delete_outline, const Color(0xFFE91E63), () {
            widget.onUpdate({'seatLayoutPath': null});
            setState(() {});
          }),
        ]),
      ])),
    ]);
  }

  Widget _actionChip(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: Colors.white, size: 13),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }

  Widget _emptyLayout() {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        width: 64, height: 64,
        decoration: BoxDecoration(color: const Color(0xFF2979FF).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.event_seat_outlined, color: Color(0xFF2979FF), size: 30),
      ),
      const SizedBox(height: 14),
      const Text('Upload Seat Layout', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      const Text('Venue floor plan or seating chart (optional)', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: const Color(0xFF2979FF).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
        child: const Text('Choose File', style: TextStyle(color: Color(0xFF2979FF), fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    ]);
  }

  Widget _advancedToggle() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _useAdvanced ? const Color(0xFF4CAF50).withValues(alpha: 0.08) : const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _useAdvanced ? const Color(0xFF4CAF50).withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.06)),
          ),
          child: Row(children: [
            Icon(Icons.grid_view_rounded, color: _useAdvanced ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E), size: 22),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Advanced Seat Map', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(_useAdvanced ? 'Enabled — high-performance 50k+ seat rendering' : 'For large venues with 50k+ seats', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
            ])),
            Switch.adaptive(
              value: _useAdvanced,
              onChanged: (v) { widget.onUpdate({'usesAdvancedSeatMap': v}); setState(() {}); },
              activeTrackColor: const Color(0xFF4CAF50),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, Color color, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.12)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12, height: 1.4)),
        ])),
      ]),
    );
  }
}
