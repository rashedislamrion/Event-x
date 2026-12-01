import 'package:flutter/material.dart';
import 'dart:ui';
import '../../utils/draft_manager.dart';
import 'widgets/basic_info_step.dart';
import 'widgets/datetime_venue_step.dart';
import 'widgets/pricing_step.dart';
import 'widgets/seat_layout_step.dart';
import 'widgets/review_publish_step.dart';

/// Advanced 5-step event creation form.
/// Steps: Basic Info → Date/Venue → Pricing → Seat Layout → Review & Publish
class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen>
    with TickerProviderStateMixin {
  int _currentStep = 0;
  static const int _totalSteps = 5;
  bool _isPublishing = false;
  late final PageController _pageCtrl;
  late final AnimationController _pulseCtrl;

  final Map<String, dynamic> _formData = {
    'name': '',
    'description': '',
    'category': 'concert',
    'eventDate': DateTime.now().add(const Duration(days: 30)),
    'eventTimeHour': 19,
    'eventTimeMinute': 0,
    'venue': '',
    'venueAddress': '',
    'imagePath': null,
    'bannerPath': null,
    'ticketTypes': <Map<String, dynamic>>[],
    'dynamicPricingEnabled': false,
    'dynamicPricingPercentage': 10.0,
    'dynamicPricingTrigger': 75,
    'earlyBirdEnabled': false,
    'earlyBirdPercentage': 15.0,
    'earlyBirdEndDate': null,
    'earlyBirdMaxTickets': null,
    'seatLayoutPath': null,
    'usesAdvancedSeatMap': false,
  };

  static const _stepMeta = [
    {'icon': Icons.info_outline, 'label': 'Info'},
    {'icon': Icons.calendar_today, 'label': 'Date'},
    {'icon': Icons.payments, 'label': 'Price'},
    {'icon': Icons.event_seat, 'label': 'Seats'},
    {'icon': Icons.preview, 'label': 'Review'},
  ];

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _checkDraft();
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  // ── Draft management ─────────────────────────────

  Future<void> _checkDraft() async {
    final has = await DraftManager.hasDraft();
    if (has && mounted) _showDraftDialog();
  }

  void _showDraftDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(children: [
          Icon(Icons.restore, color: Color(0xFF2979FF)),
          SizedBox(width: 12),
          Text('Draft Found', style: TextStyle(color: Colors.white)),
        ]),
        content: const Text('Continue from your saved draft?',
            style: TextStyle(color: Color(0xFF9E9E9E))),
        actions: [
          TextButton(
            onPressed: () async {
              await DraftManager.clearDraft();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Start Fresh',
                style: TextStyle(color: Color(0xFF9E9E9E))),
          ),
          TextButton(
            onPressed: () async {
              await _loadDraft();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Load Draft',
                style: TextStyle(color: Color(0xFF2979FF))),
          ),
        ],
      ),
    );
  }

  Future<void> _loadDraft() async {
    final draft = await DraftManager.loadDraft();
    if (draft != null) setState(() => _formData.addAll(draft));
  }

  Future<void> _saveDraft({bool showFeedback = true}) async {
    await DraftManager.saveDraft(_formData);
    if (showFeedback && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('✓ Draft saved'),
        backgroundColor: Color(0xFF4CAF50),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  // ── Navigation ───────────────────────────────────

  void _goNext() {
    if (_currentStep < _totalSteps - 1 && _validateStep()) {
      setState(() => _currentStep++);
      _pageCtrl.animateToPage(_currentStep,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut);
      _saveDraft(showFeedback: false); // auto-save silently
    } else if (_currentStep == _totalSteps - 1) {
      _publishEvent();
    }
  }

  void _goBack() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageCtrl.animateToPage(_currentStep,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut);
    }
  }

  bool _validateStep() {
    switch (_currentStep) {
      case 0:
        if (_formData['name'].toString().trim().isEmpty) {
          _snack('Please enter event name');
          return false;
        }
        if (_formData['description'].toString().trim().isEmpty) {
          _snack('Please enter event description');
          return false;
        }
        return true;
      case 1:
        if (_formData['venue'].toString().trim().isEmpty) {
          _snack('Please enter venue name');
          return false;
        }
        if (_formData['venueAddress'].toString().trim().isEmpty) {
          _snack('Please enter venue address');
          return false;
        }
        return true;
      case 2:
        final tiers = (_formData['ticketTypes'] as List?) ?? [];
        if (tiers.isEmpty) {
          _snack('Please add at least one ticket tier');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: const Color(0xFFE91E63),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  // ── Publish ──────────────────────────────────────

  Future<void> _publishEvent() async {
    setState(() => _isPublishing = true);
    await Future.delayed(const Duration(seconds: 2)); // simulate API
    if (!mounted) return;
    await DraftManager.clearDraft();
    setState(() => _isPublishing = false);
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 80, height: 80,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF388E3C)]),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 20),
          const Text('Event Published!',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text('Your event is now live and visible to users',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        ]),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Done',
                style: TextStyle(color: Color(0xFF2979FF), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirmExit() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Save Draft?', style: TextStyle(color: Colors.white)),
        content: const Text('Save your progress before leaving?',
            style: TextStyle(color: Color(0xFF9E9E9E))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Discard', style: TextStyle(color: Color(0xFFE91E63))),
          ),
          TextButton(
            onPressed: () async {
              await _saveDraft(showFeedback: false);
              if (ctx.mounted) Navigator.pop(ctx, true);
            },
            child: const Text('Save & Exit', style: TextStyle(color: Color(0xFF2979FF))),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // ── Build ────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (_currentStep > 0) {
          _goBack();
        } else {
          final nav = Navigator.of(context);
          final exit = await _confirmExit();
          if (exit && mounted) nav.pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        appBar: _appBar(),
        body: Stack(children: [
          Column(children: [
            _stepIndicator(),
            Expanded(
              child: PageView(
                controller: _pageCtrl,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  BasicInfoStep(formData: _formData, onUpdate: _update),
                  DateTimeVenueStep(formData: _formData, onUpdate: _update),
                  PricingStep(formData: _formData, onUpdate: _update),
                  SeatLayoutStep(formData: _formData, onUpdate: _update),
                  ReviewPublishStep(formData: _formData, onPublish: _publishEvent),
                ],
              ),
            ),
            _bottomNav(),
          ]),
          if (_isPublishing) _loadingOverlay(),
        ]),
      ),
    );
  }

  void _update(Map<String, dynamic> data) => setState(() => _formData.addAll(data));

  PreferredSizeWidget _appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0A0A0A),
      elevation: 0,
      leading: IconButton(
        onPressed: () async {
          if (_currentStep > 0) {
            _goBack();
          } else {
            final exit = await _confirmExit();
            if (exit && mounted) Navigator.of(context).pop();
          }
        },
        icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
      ),
      title: const Text('Create Event',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      actions: [
        IconButton(
          icon: const Icon(Icons.save_outlined, color: Colors.white),
          onPressed: () => _saveDraft(),
          tooltip: 'Save Draft',
        ),
      ],
    );
  }

  Widget _stepIndicator() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(children: [
        // Progress bar
        Row(children: List.generate(_totalSteps, (i) {
          final active = i <= _currentStep;
          return Expanded(
            child: Row(children: [
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: active
                        ? const LinearGradient(colors: [Color(0xFF2979FF), Color(0xFF1565C0)])
                        : null,
                    color: active ? null : const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              if (i < _totalSteps - 1) const SizedBox(width: 4),
            ]),
          );
        })),
        const SizedBox(height: 12),
        // Step labels
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: List.generate(_totalSteps, (i) {
          final active = i == _currentStep;
          final done = i < _currentStep;
          final meta = _stepMeta[i];
          return GestureDetector(
            onTap: i < _currentStep ? () {
              setState(() => _currentStep = i);
              _pageCtrl.animateToPage(i, duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
            } : null,
            child: Column(children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: active
                      ? const Color(0xFF2979FF)
                      : done
                          ? const Color(0xFF2979FF).withValues(alpha: 0.2)
                          : const Color(0xFF1A1A1A),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: active
                        ? const Color(0xFF2979FF)
                        : done
                            ? const Color(0xFF2979FF)
                            : Colors.white.withValues(alpha: 0.08),
                    width: active ? 2 : 1,
                  ),
                  boxShadow: active
                      ? [BoxShadow(color: const Color(0xFF2979FF).withValues(alpha: 0.3), blurRadius: 10)]
                      : null,
                ),
                child: Icon(
                  done ? Icons.check : meta['icon'] as IconData,
                  size: 14,
                  color: active || done ? Colors.white : const Color(0xFF616161),
                ),
              ),
              const SizedBox(height: 4),
              Text(meta['label'] as String,
                style: TextStyle(
                  color: active ? Colors.white : const Color(0xFF616161),
                  fontSize: 10,
                  fontWeight: active ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ]),
          );
        })),
      ]),
    );
  }

  Widget _bottomNav() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0D),
        border: Border(top: BorderSide(color: Color(0xFF1E1E1E))),
      ),
      child: SafeArea(
        top: false,
        child: Row(children: [
          if (_currentStep > 0) ...[
            Expanded(child: _navBtn('Back', Icons.arrow_back, false, _goBack)),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: _navBtn(
              _currentStep == _totalSteps - 1 ? 'Publish Event' : 'Next',
              _currentStep == _totalSteps - 1 ? Icons.publish : Icons.arrow_forward,
              true,
              _goNext,
            ),
          ),
        ]),
      ),
    );
  }

  Widget _navBtn(String label, IconData icon, bool primary, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          gradient: primary
              ? const LinearGradient(colors: [Color(0xFF2979FF), Color(0xFF1565C0)])
              : null,
          color: primary ? null : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(26),
          boxShadow: primary
              ? [BoxShadow(color: const Color(0xFF2979FF).withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 8))]
              : null,
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (!primary) Icon(icon, color: Colors.white, size: 18),
          if (!primary) const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
          if (primary) const SizedBox(width: 8),
          if (primary) Icon(icon, color: Colors.white, size: 18),
        ]),
      ),
    );
  }

  Widget _loadingOverlay() {
    return Container(
      color: Colors.black.withValues(alpha: 0.7),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: const Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(width: 48, height: 48, child: CircularProgressIndicator(strokeWidth: 3, valueColor: AlwaysStoppedAnimation(Color(0xFF2979FF)))),
            SizedBox(height: 20),
            Text('Publishing your event…', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
          ]),
        ),
      ),
    );
  }
}
