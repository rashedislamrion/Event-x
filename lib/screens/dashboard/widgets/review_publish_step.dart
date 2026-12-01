import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:io';
import 'package:intl/intl.dart';
import '../../../models/create_event_models.dart';

/// Step 5 — Review all data and publish
class ReviewPublishStep extends StatelessWidget {
  final Map<String, dynamic> formData;
  final VoidCallback onPublish;

  const ReviewPublishStep({super.key, required this.formData, required this.onPublish});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Review & Publish', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Double-check everything before publishing', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        const SizedBox(height: 24),

        // Event preview card
        _previewCard(context),
        const SizedBox(height: 18),

        // Section summaries
        _summarySection('Basic Info', Icons.info_outline, const Color(0xFF2979FF), [
          _row('Name', formData['name'] ?? '—'),
          _row('Category', _categoryLabel()),
          _row('Description', _truncate(formData['description'] ?? '—', 80)),
        ]),
        const SizedBox(height: 14),

        _summarySection('Date & Venue', Icons.calendar_today, const Color(0xFFFF9800), [
          _row('Date', _formattedDate()),
          _row('Time', _formattedTime(context)),
          _row('Venue', formData['venue'] ?? '—'),
          _row('Address', formData['venueAddress'] ?? '—'),
        ]),
        const SizedBox(height: 14),

        _summarySection('Pricing', Icons.payments, const Color(0xFF4CAF50), _pricingRows()),
        const SizedBox(height: 14),

        _summarySection('Seat Layout', Icons.event_seat, const Color(0xFF9C27B0), [
          _row('Layout', formData['seatLayoutPath'] != null ? 'Uploaded ✓' : 'Not uploaded'),
          _row('Advanced Map', formData['usesAdvancedSeatMap'] == true ? 'Enabled' : 'Disabled'),
        ]),

        const SizedBox(height: 28),

        // Readiness checklist
        _readinessChecklist(),
        const SizedBox(height: 32),
      ]),
    );
  }

  Widget _previewCard(BuildContext context) {
    final imgPath = formData['imagePath'] as String?;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Image banner
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: imgPath != null
                  ? ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), child: Image.file(File(imgPath), fit: BoxFit.cover, width: double.infinity))
                  : const Center(child: Icon(Icons.image, color: Color(0xFF2A2A2A), size: 48)),
            ),
            Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Category chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFF2979FF).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                child: Text(_categoryLabel(), style: const TextStyle(color: Color(0xFF2979FF), fontSize: 11, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 10),
              Text(formData['name']?.toString().isNotEmpty == true ? formData['name'] : 'Untitled Event',
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.calendar_today, color: Color(0xFF9E9E9E), size: 14),
                const SizedBox(width: 6),
                Text(_formattedDate(), style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                const SizedBox(width: 16),
                const Icon(Icons.location_on, color: Color(0xFF9E9E9E), size: 14),
                const SizedBox(width: 6),
                Expanded(child: Text(formData['venue'] ?? '—', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12), overflow: TextOverflow.ellipsis)),
              ]),
              const SizedBox(height: 10),
              // Ticket summary
              Row(children: [
                _miniStat('Tiers', '${_tiers.length}', const Color(0xFF2979FF)),
                const SizedBox(width: 12),
                _miniStat('Total Qty', '${_totalQty()}', const Color(0xFF4CAF50)),
                const SizedBox(width: 12),
                _miniStat('From', '৳${_minPrice()}', const Color(0xFFFF9800)),
              ]),
            ])),
          ]),
        ),
      ),
    );
  }

  Widget _miniStat(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(value, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 11)),
      ]),
    );
  }

  Widget _summarySection(String title, IconData icon, Color color, List<Widget> rows) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 14),
        ...rows,
      ]),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 90, child: Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13))),
        Expanded(child: Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500))),
      ]),
    );
  }

  Widget _readinessChecklist() {
    final checks = [
      _CheckItem('Event name', (formData['name'] ?? '').toString().trim().isNotEmpty),
      _CheckItem('Description', (formData['description'] ?? '').toString().trim().isNotEmpty),
      _CheckItem('Venue', (formData['venue'] ?? '').toString().trim().isNotEmpty),
      _CheckItem('At least 1 ticket tier', _tiers.isNotEmpty),
      _CheckItem('Event image', formData['imagePath'] != null),
    ];
    final ready = checks.every((c) => c.ok);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ready ? const Color(0xFF4CAF50).withValues(alpha: 0.06) : const Color(0xFFFF9800).withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ready ? const Color(0xFF4CAF50).withValues(alpha: 0.2) : const Color(0xFFFF9800).withValues(alpha: 0.2)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(ready ? Icons.check_circle : Icons.warning_amber_rounded, color: ready ? const Color(0xFF4CAF50) : const Color(0xFFFF9800), size: 20),
          const SizedBox(width: 10),
          Text(ready ? 'Ready to Publish!' : 'Almost Ready', style: TextStyle(color: ready ? const Color(0xFF4CAF50) : const Color(0xFFFF9800), fontSize: 15, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 14),
        ...checks.map((c) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(children: [
            Icon(c.ok ? Icons.check_circle : Icons.radio_button_unchecked, color: c.ok ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E), size: 16),
            const SizedBox(width: 10),
            Text(c.label, style: TextStyle(color: c.ok ? Colors.white : const Color(0xFF9E9E9E), fontSize: 13)),
          ]),
        )),
      ]),
    );
  }

  // ── Helpers ──────────────────────────────────────

  List<Map<String, dynamic>> get _tiers =>
      (formData['ticketTypes'] as List?)?.cast<Map<String, dynamic>>() ?? [];

  int _totalQty() {
    int total = 0;
    for (final t in _tiers) { total += int.tryParse(t['quantity']?.toString() ?? '') ?? 0; }
    return total;
  }

  String _minPrice() {
    if (_tiers.isEmpty) return '0';
    double min = double.infinity;
    for (final t in _tiers) {
      final p = double.tryParse(t['price']?.toString() ?? '') ?? 0;
      if (p > 0 && p < min) min = p;
    }
    return min == double.infinity ? '0' : min.toStringAsFixed(0);
  }

  String _categoryLabel() {
    final key = formData['category'] as String? ?? 'concert';
    try {
      return EventFormCategory.values.firstWhere((c) => c.name == key).displayName;
    } catch (_) {
      return key;
    }
  }

  String _formattedDate() {
    final d = formData['eventDate'] as DateTime?;
    if (d == null) return '—';
    return DateFormat('EEE, MMM d, yyyy').format(d);
  }

  String _formattedTime(BuildContext context) {
    final h = formData['eventTimeHour'] as int? ?? 19;
    final m = formData['eventTimeMinute'] as int? ?? 0;
    return TimeOfDay(hour: h, minute: m).format(context);
  }

  List<Widget> _pricingRows() {
    final rows = <Widget>[];
    if (_tiers.isEmpty) {
      rows.add(_row('Tiers', 'No ticket tiers added'));
    } else {
      for (int i = 0; i < _tiers.length; i++) {
        final t = _tiers[i];
        rows.add(_row(t['name']?.toString().isNotEmpty == true ? t['name'] : 'Tier ${i + 1}',
            '৳${t['price'] ?? '0'} × ${t['quantity'] ?? '0'}'));
      }
    }
    if (formData['dynamicPricingEnabled'] == true) {
      rows.add(_row('Dynamic', '+${(formData['dynamicPricingPercentage'] as num?)?.toInt() ?? 10}% at ${(formData['dynamicPricingTrigger'] as num?)?.toInt() ?? 75}% sold'));
    }
    if (formData['earlyBirdEnabled'] == true) {
      rows.add(_row('Early Bird', '-${(formData['earlyBirdPercentage'] as num?)?.toInt() ?? 15}% discount'));
    }
    return rows;
  }

  String _truncate(String s, int max) => s.length > max ? '${s.substring(0, max)}…' : s;
}

class _CheckItem {
  final String label;
  final bool ok;
  const _CheckItem(this.label, this.ok);
}
