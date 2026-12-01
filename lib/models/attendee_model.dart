import 'dart:math';

enum CheckInStatus { notCheckedIn, checkedIn, cancelled }

class Attendee {
  final String id;
  final String eventId;
  final String eventName;
  final String name;
  final String phone;
  final String email;
  final String ticketNumber;
  final String ticketType;
  final String seatNumber;
  final double amountPaid;
  final DateTime purchaseDate;
  final CheckInStatus checkInStatus;
  final DateTime? checkInTime;
  final bool isVIP;
  final bool isGuestPass;
  final String? notes;
  final String? userId;

  const Attendee({
    required this.id,
    required this.eventId,
    required this.eventName,
    required this.name,
    required this.phone,
    required this.email,
    required this.ticketNumber,
    required this.ticketType,
    required this.seatNumber,
    required this.amountPaid,
    required this.purchaseDate,
    this.checkInStatus = CheckInStatus.notCheckedIn,
    this.checkInTime,
    this.isVIP = false,
    this.isGuestPass = false,
    this.notes,
    this.userId,
  });

  Attendee copyWith({
    CheckInStatus? checkInStatus,
    DateTime? checkInTime,
    bool? isVIP,
    bool? isGuestPass,
    String? notes,
  }) {
    return Attendee(
      id: id,
      eventId: eventId,
      eventName: eventName,
      name: name,
      phone: phone,
      email: email,
      ticketNumber: ticketNumber,
      ticketType: ticketType,
      seatNumber: seatNumber,
      amountPaid: amountPaid,
      purchaseDate: purchaseDate,
      checkInStatus: checkInStatus ?? this.checkInStatus,
      checkInTime: checkInTime ?? this.checkInTime,
      isVIP: isVIP ?? this.isVIP,
      isGuestPass: isGuestPass ?? this.isGuestPass,
      notes: notes ?? this.notes,
      userId: userId,
    );
  }
}

// Mock attendee data generator
class MockAttendeeData {
  static List<Attendee> generateAttendees(
    String eventId,
    String eventName,
    int count,
  ) {
    final List<Attendee> attendees = [];
    final random = Random(42);

    final names = [
      'Rahim Ahmed',
      'Karim Hassan',
      'Fatima Khan',
      'Nadia Islam',
      'Sakib Rahman',
      'Mehedi Hasan',
      'Tasnim Jahan',
      'Rafi Abdullah',
      'Sadia Akter',
      'Imran Chowdhury',
      'Ayesha Begum',
      'Farhan Ali',
      'Labiba Rahman',
      'Tanvir Hossain',
      'Sabrina Khan',
      'Fahim Shahriar',
      'Nusrat Jahan',
      'Rakibul Islam',
      'Tania Sultana',
      'Arif Hossain',
    ];

    final ticketTypes = ['VIP', 'Premium', 'Regular', 'Student'];

    for (int i = 0; i < count; i++) {
      final name = names[i % names.length];
      final ticketType = ticketTypes[random.nextInt(ticketTypes.length)];
      final isCheckedIn = random.nextDouble() < 0.6;
      final isVIP = ticketType == 'VIP' && random.nextDouble() < 0.4;
      final isGuestPass = random.nextDouble() < 0.05;

      double amount;
      switch (ticketType) {
        case 'VIP':
          amount = 2000;
          break;
        case 'Premium':
          amount = 1500;
          break;
        case 'Student':
          amount = 500;
          break;
        default:
          amount = 800;
      }

      attendees.add(
        Attendee(
          id: 'ATT-$eventId-${i + 1}',
          eventId: eventId,
          eventName: eventName,
          name: name,
          phone: '+8801${(700000000 + i).toString()}',
          email:
              '${name.toLowerCase().replaceAll(' ', '.')}${i > 15 ? i : ''}@email.com',
          ticketNumber: 'TKT-${1000 + i}',
          ticketType: ticketType,
          seatNumber:
              '${String.fromCharCode(65 + (i ~/ 10))}-${(i % 10) + 1}',
          amountPaid: amount,
          purchaseDate: DateTime.now().subtract(
            Duration(days: random.nextInt(30)),
          ),
          checkInStatus:
              isCheckedIn ? CheckInStatus.checkedIn : CheckInStatus.notCheckedIn,
          checkInTime: isCheckedIn
              ? DateTime.now().subtract(Duration(hours: random.nextInt(3)))
              : null,
          isVIP: isVIP,
          isGuestPass: isGuestPass,
          notes: isVIP ? 'Special access backstage' : null,
        ),
      );
    }

    return attendees;
  }

  /// Returns attendees for all known demo events combined
  static List<Attendee> getAllAttendees() {
    final all = <Attendee>[];
    all.addAll(
      generateAttendees('event-1', 'Dhaka Music Fest 2026', 30),
    );
    all.addAll(
      generateAttendees('event-2', 'Tech Startup Summit', 20),
    );
    all.addAll(
      generateAttendees('event-3', 'Food & Culture Fair', 15),
    );
    return all;
  }
}
