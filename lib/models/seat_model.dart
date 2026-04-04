enum SeatStatus { available, sold, vip }

class Seat {
  final String id; // "A1", "B2", etc.
  final int row; // 0-7 (A-H)
  final int number; // 1-8
  final SeatStatus status;
  final String? avatarUrl;
  final double price;
  bool isSelected;

  Seat({
    required this.id,
    required this.row,
    required this.number,
    required this.status,
    this.avatarUrl,
    this.price = 500.0,
    this.isSelected = false,
  });

  Seat copyWith({SeatStatus? status, bool? isSelected}) {
    return Seat(
      id: id,
      row: row,
      number: number,
      status: status ?? this.status,
      avatarUrl: avatarUrl,
      price: price,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

final _vipAvatars = [
  'https://i.pravatar.cc/150?img=11',
  'https://i.pravatar.cc/150?img=22',
  'https://i.pravatar.cc/150?img=33',
  'https://i.pravatar.cc/150?img=44',
  'https://i.pravatar.cc/150?img=55',
];

/// Generates 64 seats (8 rows x 8 seats) with realistic dummy data.
List<Seat> generateDummySeats() {
  const rowLabels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

  // Predefined VIP seats (row, seat) - 0-indexed
  const vipSeats = {
    '0-4': 0, // A5
    '1-2': 1, // B3
    '2-5': 2, // C6
    '0-1': 3, // A2
    '1-6': 4, // B7
  };

  // Sold probability per row (front rows have more sold seats)
  final soldProbabilities = [0.6, 0.6, 0.4, 0.4, 0.4, 0.2, 0.2, 0.2];

  final seats = <Seat>[];

  for (int r = 0; r < 8; r++) {
    for (int s = 0; s < 8; s++) {
      final key = '$r-$s';
      final seatId = '${rowLabels[r]}${s + 1}';

      SeatStatus status;
      String? avatarUrl;

      if (vipSeats.containsKey(key)) {
        status = SeatStatus.vip;
        avatarUrl = _vipAvatars[vipSeats[key]!];
      } else {
        // Deterministic "random" using seat position
        final pseudoRandom = ((r * 17 + s * 31) % 100) / 100.0;
        status = pseudoRandom < soldProbabilities[r]
            ? SeatStatus.sold
            : SeatStatus.available;
      }

      seats.add(
        Seat(
          id: seatId,
          row: r,
          number: s + 1,
          status: status,
          avatarUrl: avatarUrl,
          price: 500.0,
        ),
      );
    }
  }

  return seats;
}
