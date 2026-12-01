import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class ResaleFilterSheet extends StatefulWidget {
  final String? currentEventId;
  final double? currentMaxPrice;
  final String? currentTicketType;
  final Function(String?, double?, String?) onApply;

  const ResaleFilterSheet({
    super.key,
    this.currentEventId,
    this.currentMaxPrice,
    this.currentTicketType,
    required this.onApply,
  });

  @override
  State<ResaleFilterSheet> createState() => _ResaleFilterSheetState();
}

class _ResaleFilterSheetState extends State<ResaleFilterSheet> {
  String? _selectedEventId;
  double? _maxPrice;
  String? _selectedTicketType;

  final List<String> _ticketTypes = ['VIP', 'Premium', 'Standard', 'Early Bird'];

  @override
  void initState() {
    super.initState();
    _selectedEventId = widget.currentEventId;
    _maxPrice = widget.currentMaxPrice;
    _selectedTicketType = widget.currentTicketType;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF121212),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filter Tickets',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Ticket Type',
                style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _ticketTypes.map((type) {
                  final isSelected = _selectedTicketType == type;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTicketType = isSelected ? null : type;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryBlue : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.primaryBlue : const Color(0xFF424242),
                        ),
                      ),
                      child: Text(
                        type,
                        style: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFFE0E0E0),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              const Text(
                'Maximum Price',
                style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
              const SizedBox(height: 12),
              SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: AppColors.primaryBlue,
                  inactiveTrackColor: const Color(0xFF424242),
                  thumbColor: Colors.white,
                  overlayColor: AppColors.primaryBlue.withValues(alpha: 0.2),
                ),
                child: Slider(
                  value: _maxPrice ?? 5000,
                  min: 500,
                  max: 10000,
                  divisions: 19,
                  label: '৳${(_maxPrice ?? 5000).toStringAsFixed(0)}',
                  onChanged: (value) {
                    setState(() {
                      _maxPrice = value;
                    });
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('৳500', style: TextStyle(color: Color(0xFF616161), fontSize: 12)),
                  Text(
                    _maxPrice == null ? 'Any' : '৳${_maxPrice!.toStringAsFixed(0)}',
                    style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
                  ),
                  const Text('৳10000+', style: TextStyle(color: Color(0xFF616161), fontSize: 12)),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedEventId = null;
                          _maxPrice = null;
                          _selectedTicketType = null;
                        });
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Reset', style: TextStyle(color: Color(0xFF9E9E9E))),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        widget.onApply(_selectedEventId, _maxPrice, _selectedTicketType);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Apply Filters', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
