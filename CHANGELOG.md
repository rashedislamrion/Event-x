# Changelog

All notable changes to **Event X (`flutter_event_x`)** are documented in this file.

## [1.0.0] - 2026-05-09

### Added
- **Authentication & Role-Based Navigation:** Login screen with User, Company (Organizer), and Guest modes via `UserProvider`.
- **Event Discovery:** Vertical TikTok-style `HomeFeedScreen`, `ExploreScreen` with filters, `LocationSelectorSheet`, `FavoritesScreen`, and `EventDetailsScreen` (including `WhosComingSection`).
- **Interactive Seat Selection:** Standard `SeatSelectionScreen` and `AdvancedSeatMapScreen` powered by `QuadTreeNode` spatial indexing and `VenueLayoutGenerator` for 50,000+ seat venues.
- **Booking & Checkout:** `OrderSummaryScreen` and `CheckoutScreen` with reservation timer, `PaymentMethodsScreen`, and `WalletScreen`.
- **Group Booking & Split Bill:** `FriendSelectionScreen`, `SeatAssignmentScreen`, `SplitBillSummaryScreen`, and `PaymentTrackerScreen`.
- **Digital Ticketing & Resale:** `TicketsScreen`, `EnhancedQRScreen` (rotating QR tokens + screen brightness control), `TransferTicketScreen`, `ListForResaleScreen`, `ResaleMarketplaceScreen`, and `WhatsAppTicketService`.
- **Identity Verification:** `NidVerificationScreen`, `NidUploadScreen`, and `NidDetailsFormScreen` (client-side UI flow).
- **Organizer Dashboard:** `DashboardHomeScreen`, `CreateEventScreen` (with `DraftManager`), `MyEventsScreen`, `TicketSalesScreen`, `RevenueScreen`, `AnalyticsScreen` (`fl_chart`), `AttendeesScreen`, and `CSVExporter`.
- **Documentation & Repository Setup:** Added comprehensive `README.md`, `docs/`, `LICENSE` (MIT), `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, and `.env.example`.
