import 'package:flutter/material.dart';
import '../../models/resale_ticket_model.dart';
import 'widgets/resale_ticket_card.dart';
import 'widgets/resale_filter_sheet.dart';

class ResaleMarketplaceScreen extends StatefulWidget {
  const ResaleMarketplaceScreen({super.key});

  @override
  State<ResaleMarketplaceScreen> createState() => _ResaleMarketplaceScreenState();
}

class _ResaleMarketplaceScreenState extends State<ResaleMarketplaceScreen> {
  List<ResaleTicket> _allTickets = [];
  List<ResaleTicket> _filteredTickets = [];
  
  final TextEditingController _searchController = TextEditingController();
  
  String? _filterEventId;
  double? _maxPrice;
  String? _filterTicketType;
  
  @override
  void initState() {
    super.initState();
    _loadResaleTickets();
    _searchController.addListener(_filterTickets);
  }
  
  void _loadResaleTickets() {
    _allTickets = MockResaleData.generateResaleTickets();
    _filteredTickets = List.from(_allTickets);
  }
  
  void _filterTickets() {
    setState(() {
      _filteredTickets = _allTickets.where((ticket) {
        // Search filter
        final query = _searchController.text.toLowerCase();
        if (query.isNotEmpty) {
          if (!ticket.eventName.toLowerCase().contains(query) &&
              !ticket.seatNumber.toLowerCase().contains(query)) {
            return false;
          }
        }
        
        // Event filter
        if (_filterEventId != null && ticket.eventId != _filterEventId) {
          return false;
        }
        
        // Price filter
        if (_maxPrice != null && ticket.resalePrice > _maxPrice!) {
          return false;
        }
        
        // Ticket type filter
        if (_filterTicketType != null && ticket.ticketType != _filterTicketType) {
          return false;
        }
        
        return ticket.status == ResaleStatus.active;
      }).toList();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('Ticket Resale Market', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildInfoBanner(),
          _buildSearchBar(),
          _buildStatsRow(),
          Expanded(
            child: _buildTicketList(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF2979FF).withValues(alpha: 0.2), Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2979FF).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF2979FF)),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              '10% platform commission on all resale tickets',
              style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFF9E9E9E)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Search events, seats...',
                hintStyle: TextStyle(color: Color(0xFF616161)),
                border: InputBorder.none,
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, color: Color(0xFF9E9E9E)),
              onPressed: () => _searchController.clear(),
            ),
        ],
      ),
    );
  }
  
  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${_filteredTickets.length} tickets available',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_filterEventId != null || _maxPrice != null || _filterTicketType != null)
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _filterEventId = null;
                  _maxPrice = null;
                  _filterTicketType = null;
                });
                _filterTickets();
              },
              icon: const Icon(Icons.clear, size: 16),
              label: const Text('Clear Filters'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF2979FF),
              ),
            ),
        ],
      ),
    );
  }
  
  Widget _buildTicketList() {
    if (_filteredTickets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.confirmation_number_outlined, size: 64, color: Color(0xFF616161)),
            const SizedBox(height: 16),
            const Text(
              'No resale tickets available',
              style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 16),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _filteredTickets.length,
      itemBuilder: (context, index) {
        return ResaleTicketCard(
          ticket: _filteredTickets[index],
          onTap: () => _showPurchaseDialog(_filteredTickets[index]),
        );
      },
    );
  }
  
  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ResaleFilterSheet(
        currentEventId: _filterEventId,
        currentMaxPrice: _maxPrice,
        currentTicketType: _filterTicketType,
        onApply: (eventId, maxPrice, ticketType) {
          setState(() {
            _filterEventId = eventId;
            _maxPrice = maxPrice;
            _filterTicketType = ticketType;
          });
          _filterTickets();
        },
      ),
    );
  }
  
  void _showPurchaseDialog(ResaleTicket ticket) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Purchase Resale Ticket', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPriceRow('Ticket Price', ticket.resalePrice),
            _buildPriceRow('Platform Fee (10%)', ticket.commission),
            const Divider(color: Color(0xFF2A2A2A)),
            _buildPriceRow('Total', ticket.resalePrice, isBold: true),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF9E9E9E))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _purchaseResaleTicket(ticket);
            },
            child: const Text('Purchase', style: TextStyle(color: Color(0xFF2979FF))),
          ),
        ],
      ),
    );
  }
  
  Widget _buildPriceRow(String label, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
            '৳${amount.toStringAsFixed(0)}',
            style: TextStyle(
              color: isBold ? Colors.white : const Color(0xFF9E9E9E),
              fontSize: isBold ? 16 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
  
  void _purchaseResaleTicket(ResaleTicket ticket) {
    // Mock purchase flow
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✓ Ticket purchased successfully!'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
