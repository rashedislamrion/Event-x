class Friend {
  final String id;
  final String name;
  final String phone;
  final String? avatar;
  final bool isAttending;
  final String? seatId;
  final bool showOnMap;
  
  const Friend({
    required this.id,
    required this.name,
    required this.phone,
    this.avatar,
    this.isAttending = false,
    this.seatId,
    this.showOnMap = true,
  });
}

enum PaymentStatus { pending, paid, failed }

class SeatAssignment {
  final String seatId;
  final Friend friend;
  final double price;
  PaymentStatus paymentStatus;
  
  SeatAssignment({
    required this.seatId,
    required this.friend,
    required this.price,
    this.paymentStatus = PaymentStatus.pending,
  });
}

class GroupBooking {
  final String id;
  final String eventId;
  final String organizerId;
  final List<SeatAssignment> assignments;
  final DateTime createdAt;
  final DateTime expiresAt;
  
  GroupBooking({
    required this.id,
    required this.eventId,
    required this.organizerId,
    required this.assignments,
    required this.createdAt,
    required this.expiresAt,
  });
  
  double get totalAmount => 
      assignments.fold(0, (sum, a) => sum + a.price);
  
  double get paidAmount => 
      assignments
          .where((a) => a.paymentStatus == PaymentStatus.paid)
          .fold(0, (sum, a) => sum + a.price);
  
  double get pendingAmount => totalAmount - paidAmount;
  
  int get totalSeats => assignments.length;
  
  int get paidSeats => 
      assignments.where((a) => a.paymentStatus == PaymentStatus.paid).length;
  
  bool get isFullyPaid => paidSeats == totalSeats;
}

// Mock Friends Data
class MockFriendsData {
  static final List<Friend> mockFriends = [
    Friend(
      id: '1',
      name: 'Rahim Ahmed',
      phone: '+8801712345671',
      avatar: '😊',
    ),
    Friend(
      id: '2',
      name: 'Karim Hassan',
      phone: '+8801812345672',
      avatar: '🎯',
    ),
    Friend(
      id: '3',
      name: 'Fatima Khan',
      phone: '+8801912345673',
      avatar: '🌟',
    ),
    Friend(
      id: '4',
      name: 'Nadia Islam',
      phone: '+8801512345674',
      avatar: '💫',
    ),
    Friend(
      id: '5',
      name: 'Sakib Rahman',
      phone: '+8801612345675',
      avatar: '🎨',
    ),
    Friend(
      id: '6',
      name: 'Mehedi Hasan',
      phone: '+8801712345676',
      avatar: '🚀',
    ),
    Friend(
      id: '7',
      name: 'Tasnim Jahan',
      phone: '+8801812345677',
      avatar: '✨',
    ),
    Friend(
      id: '8',
      name: 'Rafi Abdullah',
      phone: '+8801912345678',
      avatar: '🎭',
    ),
  ];
}

// Mock attending friends for Social Seating feature
class MockAttendingFriends {
  static List<Friend> getAttendingFriends(String eventId) {
    return [
      Friend(
        id: '1',
        name: 'Rahim Ahmed',
        phone: '+8801712345671',
        avatar: '😊',
        isAttending: true,
        seatId: 'A1',
        showOnMap: true,
      ),
      Friend(
        id: '2',
        name: 'Karim Hassan',
        phone: '+8801812345672',
        avatar: '🎯',
        isAttending: true,
        seatId: 'B5',
        showOnMap: true,
      ),
      Friend(
        id: '3',
        name: 'Fatima Khan',
        phone: '+8801912345673',
        avatar: '🌟',
        isAttending: true,
        seatId: 'C1',
        showOnMap: true,
      ),
      Friend(
        id: '5',
        name: 'Sakib Rahman',
        phone: '+8801612345675',
        avatar: '🎨',
        isAttending: true,
        seatId: 'D7',
        showOnMap: false,
      ),
      Friend(
        id: '7',
        name: 'Tasnim Jahan',
        phone: '+8801812345677',
        avatar: '✨',
        isAttending: true,
        seatId: 'A8',
        showOnMap: true,
      ),
    ];
  }
}
