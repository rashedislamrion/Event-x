import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:intl/intl.dart';

/// Step 2 — Date picker, time picker, venue name & address
class DateTimeVenueStep extends StatefulWidget {
  final Map<String, dynamic> formData;
  final Function(Map<String, dynamic>) onUpdate;

  const DateTimeVenueStep({
    super.key,
    required this.formData,
    required this.onUpdate,
  });

  @override
  State<DateTimeVenueStep> createState() => _DateTimeVenueStepState();
}

class _DateTimeVenueStepState extends State<DateTimeVenueStep> {
  late TextEditingController _venueCtrl;
  late TextEditingController _addressCtrl;

  @override
  void initState() {
    super.initState();
    _venueCtrl = TextEditingController(text: widget.formData['venue'] ?? '');
    _addressCtrl = TextEditingController(text: widget.formData['venueAddress'] ?? '');
    _venueCtrl.addListener(_sync);
    _addressCtrl.addListener(_sync);
  }

  void _sync() {
    widget.onUpdate({'venue': _venueCtrl.text, 'venueAddress': _addressCtrl.text});
  }

  DateTime get _date => widget.formData['eventDate'] as DateTime? ?? DateTime.now().add(const Duration(days: 30));
  int get _hour => widget.formData['eventTimeHour'] as int? ?? 19;
  int get _minute => widget.formData['eventTimeMinute'] as int? ?? 0;

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context, initialDate: _date,
      firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 730)),
      builder: (c, ch) => Theme(data: ThemeData.dark().copyWith(colorScheme: const ColorScheme.dark(primary: Color(0xFF2979FF), surface: Color(0xFF1A1A1A))), child: ch!),
    );
    if (d != null) { widget.onUpdate({'eventDate': d}); setState(() {}); }
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context, initialTime: TimeOfDay(hour: _hour, minute: _minute),
      builder: (c, ch) => Theme(data: ThemeData.dark().copyWith(colorScheme: const ColorScheme.dark(primary: Color(0xFF2979FF), surface: Color(0xFF1A1A1A))), child: ch!),
    );
    if (t != null) { widget.onUpdate({'eventTimeHour': t.hour, 'eventTimeMinute': t.minute}); setState(() {}); }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Date, Time & Venue', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('When and where is your event?', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        const SizedBox(height: 24),
        Row(children: [Expanded(child: _pickerCard(Icons.calendar_today, 'Date', DateFormat('EEE, MMM d, yyyy').format(_date), _pickDate)), const SizedBox(width: 12), Expanded(child: _pickerCard(Icons.access_time_rounded, 'Time', TimeOfDay(hour: _hour, minute: _minute).format(context), _pickTime))]),
        const SizedBox(height: 16),
        _daysHint(),
        const SizedBox(height: 24),
        _field('Venue Name *', _venueCtrl, 'e.g. Bangabandhu Stadium', Icons.location_on_outlined),
        const SizedBox(height: 18),
        _field('Venue Address *', _addressCtrl, 'Full address with area, city', Icons.map_outlined, maxLines: 2),
        const SizedBox(height: 28),
        _mapPlaceholder(),
        const SizedBox(height: 32),
      ]),
    );
  }

  Widget _pickerCard(IconData icon, String label, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A).withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [Icon(icon, color: const Color(0xFF2979FF), size: 18), const SizedBox(width: 8), Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12, fontWeight: FontWeight.w500))]),
              const SizedBox(height: 10),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _daysHint() {
    final days = _date.difference(DateTime.now()).inDays;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: const Color(0xFF2979FF).withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFF2979FF).withValues(alpha: 0.15))),
      child: Row(children: [const Icon(Icons.info_outline, color: Color(0xFF2979FF), size: 16), const SizedBox(width: 10), Text('Event is ${days > 0 ? "$days days from now" : "Today"}', style: const TextStyle(color: Color(0xFF2979FF), fontSize: 13, fontWeight: FontWeight.w500))]),
    );
  }

  Widget _field(String label, TextEditingController ctrl, String hint, IconData icon, {int maxLines = 1}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13, fontWeight: FontWeight.w500)),
      const SizedBox(height: 8),
      Container(
        decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withValues(alpha: 0.06))),
        child: TextField(controller: ctrl, maxLines: maxLines, style: const TextStyle(color: Colors.white, fontSize: 15), decoration: InputDecoration(hintText: hint, hintStyle: TextStyle(color: const Color(0xFF9E9E9E).withValues(alpha: 0.5), fontSize: 14), prefixIcon: Icon(icon, color: const Color(0xFF2979FF), size: 20), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14))),
      ),
    ]);
  }

  Widget _mapPlaceholder() {
    return Container(
      height: 120, width: double.infinity,
      decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withValues(alpha: 0.06))),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.map_outlined, color: Colors.white.withValues(alpha: 0.15), size: 36),
        const SizedBox(height: 8),
        Text(_venueCtrl.text.isNotEmpty ? _venueCtrl.text : 'Map preview', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
      ]),
    );
  }

  @override
  void dispose() { _venueCtrl.dispose(); _addressCtrl.dispose(); super.dispose(); }
}
