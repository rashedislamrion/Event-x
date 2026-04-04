import 'event_model.dart';

class Ticket {
  final String id;
  final Event event;
  final String ticketId;
  final int quantity;
  final String row;
  final String seats;
  final DateTime eventDate;
  final String venue;
  final String qrCode;
  final TicketStatus status;
  bool isTransferable;

  Ticket({
    required this.id,
    required this.event,
    required this.ticketId,
    required this.quantity,
    required this.row,
    required this.seats,
    required this.eventDate,
    required this.venue,
    required this.qrCode,
    required this.status,
    this.isTransferable = true,
  });
}

enum TicketStatus { active, transferred, used, cancelled }

// Keep the old name for backward compatibility if needed, or update the whole app
typedef TicketModel = Ticket;

final List<Ticket> dummyTickets = [
  Ticket(
    id: '1',
    event: dummyEvents[1], // Coke Studio
    ticketId: '8847-7447',
    quantity: 2,
    row: 'B',
    seats: '12-13',
    eventDate: DateTime(2024, 11, 15),
    venue: 'ICCB Expo Zone, Dhaka',
    qrCode: 'placeholder_qr',
    status: TicketStatus.active,
  ),
  Ticket(
    id: '2',
    event: dummyEvents[0], // Naveed's Comedy
    ticketId: '9921-2342',
    quantity: 1,
    row: 'A',
    seats: '05',
    eventDate: DateTime(2024, 12, 05),
    venue: 'Gulshan 2, Dhaka',
    qrCode: 'placeholder_qr',
    status: TicketStatus.active,
  ),
];
