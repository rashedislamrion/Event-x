# Seat Selection Architecture — Event X

Event X supports two seat selection modes under `lib/screens/seat_selection/`:

## 1. Standard Seat Selection (`SeatSelectionScreen`)
- Uses `Seat` (`lib/models/seat_model.dart`) with `SeatStatus` (`available`, `selected`, `booked`, `vip`).
- Rendered via `SeatGrid` and `LegendWidget` for small-to-medium venues.

## 2. Large-Venue Interactive Seat Map (`AdvancedSeatMapScreen`)
Designed for stadiums and large concerts (50,000+ seats):
- **Procedural Layout (`VenueLayoutGenerator`):** Generates a `VenueLayout` (`canvasWidth: 2000`, `canvasHeight: 1600`) with multiple `VenueSection` zones (e.g., VIP, Premium, Regular Left/Right).
- **Custom Canvas Rendering (`AdvancedSeatMapPainter`):** Renders sections and individual seats on a `CustomPainter` canvas with pan/zoom support.
- **Spatial Indexing (`QuadTreeNode` in `lib/utils/quadtree.dart`):** Partitions the venue 2D space using `QTRectangle` boundaries (`capacity = 4` per node) to provide `O(log N)` touch hit-testing and viewport culling.
