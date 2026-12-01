import '../models/advanced_seat_model.dart';

/// Axis-aligned bounding rectangle for QuadTree spatial partitioning
class QTRectangle {
  final double x, y, width, height;

  const QTRectangle(this.x, this.y, this.width, this.height);

  /// Check if a point lies within this rectangle
  bool contains(double pointX, double pointY) {
    return pointX >= x &&
        pointX <= x + width &&
        pointY >= y &&
        pointY <= y + height;
  }

  /// Check if this rectangle intersects with another
  bool intersects(QTRectangle other) {
    return !(other.x > x + width ||
        other.x + other.width < x ||
        other.y > y + height ||
        other.y + other.height < y);
  }
}

/// QuadTree node for spatial indexing of seats
/// Provides O(log N) lookup for touch detection on 50k+ seats
class QuadTreeNode {
  final QTRectangle boundary;
  final int capacity;
  final List<AdvancedSeat> seats = [];

  QuadTreeNode? northWest;
  QuadTreeNode? northEast;
  QuadTreeNode? southWest;
  QuadTreeNode? southEast;

  bool divided = false;

  QuadTreeNode(this.boundary, {this.capacity = 4});

  /// Insert a seat into the QuadTree
  bool insert(AdvancedSeat seat) {
    if (!boundary.contains(seat.x, seat.y)) {
      return false;
    }

    if (seats.length < capacity) {
      seats.add(seat);
      return true;
    }

    if (!divided) {
      _subdivide();
    }

    return northWest!.insert(seat) ||
        northEast!.insert(seat) ||
        southWest!.insert(seat) ||
        southEast!.insert(seat);
  }

  void _subdivide() {
    final x = boundary.x;
    final y = boundary.y;
    final w = boundary.width / 2;
    final h = boundary.height / 2;

    northWest = QuadTreeNode(QTRectangle(x, y, w, h), capacity: capacity);
    northEast = QuadTreeNode(QTRectangle(x + w, y, w, h), capacity: capacity);
    southWest = QuadTreeNode(QTRectangle(x, y + h, w, h), capacity: capacity);
    southEast =
        QuadTreeNode(QTRectangle(x + w, y + h, w, h), capacity: capacity);

    divided = true;
  }

  /// Query all seats within a rectangular range
  List<AdvancedSeat> query(QTRectangle range, {List<AdvancedSeat>? found}) {
    found ??= [];

    if (!boundary.intersects(range)) {
      return found;
    }

    for (final seat in seats) {
      if (range.contains(seat.x, seat.y)) {
        found.add(seat);
      }
    }

    if (divided) {
      northWest!.query(range, found: found);
      northEast!.query(range, found: found);
      southWest!.query(range, found: found);
      southEast!.query(range, found: found);
    }

    return found;
  }

  /// Find the nearest seat to a given point within maxDistance
  /// Uses squared distance for performance (avoids sqrt)
  AdvancedSeat? findNearest(double x, double y, {double maxDistance = 30}) {
    final searchRange = QTRectangle(
      x - maxDistance,
      y - maxDistance,
      maxDistance * 2,
      maxDistance * 2,
    );

    final candidates = query(searchRange);

    if (candidates.isEmpty) return null;

    AdvancedSeat? nearest;
    double minDistanceSq = maxDistance * maxDistance;

    for (final seat in candidates) {
      final dx = seat.x - x;
      final dy = seat.y - y;
      final distanceSq = dx * dx + dy * dy;
      if (distanceSq < minDistanceSq) {
        minDistanceSq = distanceSq;
        nearest = seat;
      }
    }

    return nearest;
  }
}
