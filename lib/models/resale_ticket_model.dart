
enum ResaleStatus { active, sold, cancelled, expired }

class ResaleTicket {
  final String id;
  final String ticketId;
  final String eventId;
  final String eventName;
  final String eventDate;
  final String eventVenue;
  final String ticketType;
  final String seatNumber;
  final double originalPrice;
  final double resalePrice;
  final double commission; // Platform fee (10%)
  final double sellerReceives;
  final String sellerId;
  final String sellerName;
  final ResaleStatus status;
  final DateTime listedAt;
  final DateTime? soldAt;
  final String? buyerId;
  
  const ResaleTicket({
    required this.id,
    required this.ticketId,
    required this.eventId,
    required this.eventName,
    required this.eventDate,
    required this.eventVenue,
    required this.ticketType,
    required this.seatNumber,
    required this.originalPrice,
    required this.resalePrice,
    required this.commission,
    required this.sellerReceives,
    required this.sellerId,
    required this.sellerName,
    this.status = ResaleStatus.active,
    required this.listedAt,
    this.soldAt,
    this.buyerId,
  });
  
  factory ResaleTicket.fromTicket({
    required String ticketId,
    required String eventId,
    required String eventName,
    required String eventDate,
    required String eventVenue,
    required String ticketType,
    required String seatNumber,
    required double originalPrice,
    required double resalePrice,
    required String sellerId,
    required String sellerName,
  }) {
    final commission = resalePrice * 0.10; // 10% commission
    final sellerReceives = resalePrice - commission;
    
    return ResaleTicket(
      id: 'RSL-${DateTime.now().millisecondsSinceEpoch}',
      ticketId: ticketId,
      eventId: eventId,
      eventName: eventName,
      eventDate: eventDate,
      eventVenue: eventVenue,
      ticketType: ticketType,
      seatNumber: seatNumber,
      originalPrice: originalPrice,
      resalePrice: resalePrice,
      commission: commission,
      sellerReceives: sellerReceives,
      sellerId: sellerId,
      sellerName: sellerName,
      listedAt: DateTime.now(),
    );
  }
  
  ResaleTicket copyWith({
    ResaleStatus? status,
    DateTime? soldAt,
    String? buyerId,
  }) {
    return ResaleTicket(
      id: id,
      ticketId: ticketId,
      eventId: eventId,
      eventName: eventName,
      eventDate: eventDate,
      eventVenue: eventVenue,
      ticketType: ticketType,
      seatNumber: seatNumber,
      originalPrice: originalPrice,
      resalePrice: resalePrice,
      commission: commission,
      sellerReceives: sellerReceives,
      sellerId: sellerId,
      sellerName: sellerName,
      status: status ?? this.status,
      listedAt: listedAt,
      soldAt: soldAt ?? this.soldAt,
      buyerId: buyerId ?? this.buyerId,
    );
  }
}

// Mock resale data
class MockResaleData {
  static List<ResaleTicket> generateResaleTickets() {
    return [
      ResaleTicket(
        id: 'RSL-001',
        ticketId: 'TKT-1234',
        eventId: 'event-1',
        eventName: 'Summer Music Festival 2026',
        eventDate: 'June 15, 2026',
        eventVenue: 'Army Stadium',
        ticketType: 'VIP',
        seatNumber: 'A-15',
        originalPrice: 2000,
        resalePrice: 1800,
        commission: 180,
        sellerReceives: 1620,
        sellerId: 'user-123',
        sellerName: 'Rahim Ahmed',
        status: ResaleStatus.active,
        listedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      ResaleTicket(
        id: 'RSL-002',
        ticketId: 'TKT-5678',
        eventId: 'event-2',
        eventName: 'Rock Concert Night',
        eventDate: 'July 20, 2026',
        eventVenue: 'Bashundhara Arena',
        ticketType: 'Premium',
        seatNumber: 'B-22',
        originalPrice: 1500,
        resalePrice: 1200,
        commission: 120,
        sellerReceives: 1080,
        sellerId: 'user-456',
        sellerName: 'Karim Hassan',
        status: ResaleStatus.active,
        listedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      // Add more mock tickets...
    ];
  }
}
