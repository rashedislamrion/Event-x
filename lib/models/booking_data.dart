import 'event_model.dart';
import 'seat_model.dart';

enum PaymentMethod { bkash, nagad, visaCard }

class BookingData {
  final Event event;
  final List<Seat> selectedSeats;
  final PaymentMethod selectedPayment;
  final bool splitBill;

  BookingData({
    required this.event,
    required this.selectedSeats,
    this.selectedPayment = PaymentMethod.bkash,
    this.splitBill = false,
  });

  double get subtotal => selectedSeats.fold(0, (sum, seat) => sum + seat.price);
  double get serviceFeePercentage => 0.05; // 5%
  double get serviceFee => subtotal * serviceFeePercentage;
  double get totalAmount => subtotal + serviceFee;

  BookingData copyWith({
    Event? event,
    List<Seat>? selectedSeats,
    PaymentMethod? selectedPayment,
    bool? splitBill,
  }) {
    return BookingData(
      event: event ?? this.event,
      selectedSeats: selectedSeats ?? this.selectedSeats,
      selectedPayment: selectedPayment ?? this.selectedPayment,
      splitBill: splitBill ?? this.splitBill,
    );
  }
}

class OrderSummary {
  final String ticketType; // "General Admission"
  final String description; // "Standing area, Food court access"
  final int quantity;
  final double pricePerTicket;
  final double subtotal;
  final double serviceFee;
  final double total;

  OrderSummary({
    required this.ticketType,
    required this.description,
    required this.quantity,
    required this.pricePerTicket,
    required this.subtotal,
    required this.serviceFee,
    required this.total,
  });
}
