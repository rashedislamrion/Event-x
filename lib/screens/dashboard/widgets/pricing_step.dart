import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../models/create_event_models.dart';

/// Step 3 — Ticket tiers, dynamic pricing, early bird discounts
class PricingStep extends StatefulWidget {
  final Map<String, dynamic> formData;
  final Function(Map<String, dynamic>) onUpdate;

  const PricingStep({super.key, required this.formData, required this.onUpdate});

  @override
  State<PricingStep> createState() => _PricingStepState();
}

class _PricingStepState extends State<PricingStep> {
  List<Map<String, dynamic>> get _tiers =>
      (widget.formData['ticketTypes'] as List?)?.cast<Map<String, dynamic>>() ?? [];

  bool get _dynEnabled => widget.formData['dynamicPricingEnabled'] == true;
  double get _dynPercent => (widget.formData['dynamicPricingPercentage'] as num?)?.toDouble() ?? 10.0;
  int get _dynTrigger => (widget.formData['dynamicPricingTrigger'] as num?)?.toInt() ?? 75;

  bool get _ebEnabled => widget.formData['earlyBirdEnabled'] == true;
  double get _ebPercent => (widget.formData['earlyBirdPercentage'] as num?)?.toDouble() ?? 15.0;
  int? get _ebMax => (widget.formData['earlyBirdMaxTickets'] as num?)?.toInt();

  void _addTier() {
    final tiers = List<Map<String, dynamic>>.from(_tiers);
    tiers.add({'name': '', 'price': '', 'quantity': '', 'description': ''});
    widget.onUpdate({'ticketTypes': tiers});
    setState(() {});
  }

  void _removeTier(int i) {
    final tiers = List<Map<String, dynamic>>.from(_tiers);
    tiers.removeAt(i);
    widget.onUpdate({'ticketTypes': tiers});
    setState(() {});
  }

  void _updateTier(int i, String key, String val) {
    final tiers = List<Map<String, dynamic>>.from(_tiers);
    tiers[i] = Map<String, dynamic>.from(tiers[i]);
    tiers[i][key] = val;
    widget.onUpdate({'ticketTypes': tiers});
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Ticket Pricing', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Set up ticket tiers and pricing rules', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        const SizedBox(height: 24),

        // Ticket tiers
        ..._tiers.asMap().entries.map((e) => _tierCard(e.key, e.value)),
        const SizedBox(height: 12),
        _addTierBtn(),
        const SizedBox(height: 28),

        // Dynamic pricing
        _sectionLabel('Dynamic Pricing'),
        const SizedBox(height: 10),
        _toggleCard(
          title: 'Enable Dynamic Pricing',
          subtitle: 'Auto-increase prices as tickets sell',
          icon: Icons.trending_up,
          value: _dynEnabled,
          onChanged: (v) { widget.onUpdate({'dynamicPricingEnabled': v}); setState(() {}); },
        ),
        if (_dynEnabled) ...[
          const SizedBox(height: 14),
          _dynamicPricingConfig(),
        ],

        const SizedBox(height: 24),

        // Early bird
        _sectionLabel('Early Bird Discount'),
        const SizedBox(height: 10),
        _toggleCard(
          title: 'Enable Early Bird',
          subtitle: 'Offer discounted early access pricing',
          icon: Icons.access_alarm,
          value: _ebEnabled,
          onChanged: (v) { widget.onUpdate({'earlyBirdEnabled': v}); setState(() {}); },
        ),
        if (_ebEnabled) ...[
          const SizedBox(height: 14),
          _earlyBirdConfig(),
        ],

        const SizedBox(height: 32),
      ]),
    );
  }

  Widget _tierCard(int index, Map<String, dynamic> tier) {
    final color = TicketTierColors.forIndex(index);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 10),
            Text('Tier ${index + 1}', style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
          ]),
          if (_tiers.length > 1)
            GestureDetector(
              onTap: () => _removeTier(index),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: const Color(0xFFE91E63).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                child: const Icon(Icons.close, size: 16, color: Color(0xFFE91E63)),
              ),
            ),
        ]),
        const SizedBox(height: 14),
        _smallField(tier['name'] ?? '', 'Ticket Name', (v) => _updateTier(index, 'name', v)),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _smallField(tier['price'] ?? '', '৳ Price', (v) => _updateTier(index, 'price', v), keyboard: TextInputType.number)),
          const SizedBox(width: 10),
          Expanded(child: _smallField(tier['quantity'] ?? '', 'Quantity', (v) => _updateTier(index, 'quantity', v), keyboard: TextInputType.number)),
        ]),
        const SizedBox(height: 10),
        _smallField(tier['description'] ?? '', 'Description (optional)', (v) => _updateTier(index, 'description', v)),
      ]),
    );
  }

  Widget _smallField(String initial, String label, ValueChanged<String> onChanged, {TextInputType keyboard = TextInputType.text}) {
    return TextFormField(
      initialValue: initial,
      keyboardType: keyboard,
      style: const TextStyle(color: Colors.white, fontSize: 13),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 11),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF2979FF))),
      ),
    );
  }

  Widget _addTierBtn() {
    return GestureDetector(
      onTap: _addTier,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF2979FF).withValues(alpha: 0.3), width: 1.5),
        ),
        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.add, color: Color(0xFF2979FF), size: 20),
          SizedBox(width: 8),
          Text('Add Ticket Tier', style: TextStyle(color: Color(0xFF2979FF), fontSize: 14, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }

  Widget _toggleCard({required String title, required String subtitle, required IconData icon, required bool value, required ValueChanged<bool> onChanged}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: value ? const Color(0xFF2979FF).withValues(alpha: 0.08) : const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: value ? const Color(0xFF2979FF).withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.06)),
          ),
          child: Row(children: [
            Icon(icon, color: value ? const Color(0xFF2979FF) : const Color(0xFF9E9E9E), size: 22),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 3),
              Text(subtitle, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
            ])),
            Switch.adaptive(value: value, onChanged: onChanged, activeTrackColor: const Color(0xFF2979FF)),
          ]),
        ),
      ),
    );
  }

  Widget _dynamicPricingConfig() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _configRow('Price increase', '${_dynPercent.toInt()}%', Icons.arrow_upward),
        const SizedBox(height: 12),
        Slider(value: _dynPercent, min: 5, max: 50, divisions: 9, activeColor: const Color(0xFF2979FF), inactiveColor: const Color(0xFF2A2A2A),
          label: '${_dynPercent.toInt()}%',
          onChanged: (v) { widget.onUpdate({'dynamicPricingPercentage': v}); setState(() {}); }),
        const SizedBox(height: 12),
        _configRow('Trigger at', '$_dynTrigger% sold', Icons.speed),
        const SizedBox(height: 12),
        Slider(value: _dynTrigger.toDouble(), min: 50, max: 95, divisions: 9, activeColor: const Color(0xFFFF9800), inactiveColor: const Color(0xFF2A2A2A),
          label: '$_dynTrigger%',
          onChanged: (v) { widget.onUpdate({'dynamicPricingTrigger': v.toInt()}); setState(() {}); }),
      ]),
    );
  }

  Widget _earlyBirdConfig() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _configRow('Discount', '${_ebPercent.toInt()}%', Icons.discount),
        const SizedBox(height: 12),
        Slider(value: _ebPercent, min: 5, max: 50, divisions: 9, activeColor: const Color(0xFF4CAF50), inactiveColor: const Color(0xFF2A2A2A),
          label: '${_ebPercent.toInt()}%',
          onChanged: (v) { widget.onUpdate({'earlyBirdPercentage': v}); setState(() {}); }),
        const SizedBox(height: 12),
        _configRow('Max tickets', _ebMax?.toString() ?? 'Unlimited', Icons.confirmation_number),
        const SizedBox(height: 12),
        _smallField(_ebMax?.toString() ?? '', 'Max early bird tickets (optional)', (v) {
          widget.onUpdate({'earlyBirdMaxTickets': int.tryParse(v)});
        }, keyboard: TextInputType.number),
      ]),
    );
  }

  Widget _configRow(String label, String value, IconData icon) {
    return Row(children: [
      Icon(icon, color: const Color(0xFF9E9E9E), size: 16),
      const SizedBox(width: 10),
      Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
      const Spacer(),
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
    ]);
  }

  Widget _sectionLabel(String text) {
    return Text(text, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600));
  }
}
