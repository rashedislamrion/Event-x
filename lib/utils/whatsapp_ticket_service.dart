import 'package:url_launcher/url_launcher.dart';
import '../models/booking_data.dart';
import '../models/seat_model.dart';

/// Utility for generating WhatsApp ticket messages and deep-linking.
class WhatsAppTicketService {
  WhatsAppTicketService._();

  /// Generates a formatted ticket confirmation message from booking data.
  static String generateTicketMessage(BookingData booking) {
    final event = booking.event;
    final seats = booking.selectedSeats.map((s) => s.id).join(', ');
    final ticketType = booking.selectedSeats.isNotEmpty &&
            booking.selectedSeats.first.status == SeatStatus.vip
        ? 'VIP'
        : 'General';

    return '''
🎟️ *Event-X Ticket Confirmation*

📌 *Event:* ${event.title}
📅 *Date:* ${event.date}
⏰ *Time:* ${event.time}
📍 *Venue:* ${event.venue}, ${event.location}

🎫 *Ticket Details:*
• Type: $ticketType
• Seats: $seats
• Quantity: ${booking.selectedSeats.length}

💰 *Payment:*
• Subtotal: ৳${booking.subtotal.toInt()}
• Service Fee: ৳${booking.serviceFee.toInt()}
• *Total Paid: ৳${booking.totalAmount.toInt()}*

📱 Show this message at the entrance
🔒 Powered by Event-X

_Please do not share this ticket._''';
  }

  /// Opens WhatsApp with the given message (no specific contact).
  static Future<bool> launchWhatsApp(String message) async {
    final encoded = Uri.encodeComponent(message);
    final uri = Uri.parse('whatsapp://send?text=$encoded');

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return true;
    }
    return false;
  }

  /// Opens WhatsApp to a specific phone number with the message.
  static Future<bool> launchWhatsAppToContact(
      String phone, String message) async {
    final encoded = Uri.encodeComponent(message);
    final uri = Uri.parse('whatsapp://send?phone=$phone&text=$encoded');

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return true;
    }
    return false;
  }
}
