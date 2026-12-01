# Features Inventory — Event X

## 1. Authentication & Role Switching (`lib/screens/auth/`)
- `LoginScreen`: Email/phone and password UI, sign-up toggle, and role selection (User, Company, Guest).

## 2. Event Discovery (`lib/screens/home_feed/`, `explore/`, `location_selector/`, `favorites/`, `event_details/`)
- **Home Feed:** Vertical `PageView` reel-style event feed with interactive like, comment, share, and ticket actions.
- **Explore:** Event search and category filtering.
- **Location Selector:** City/location picker bottom sheet.
- **Favorites:** Saved events list.
- **Event Details:** Venue, schedule, pricing, and `WhosComingSection` social indicator.

## 3. Seat Selection (`lib/screens/seat_selection/`)
- **Standard Seat Map (`SeatSelectionScreen`):** Grid-based seat selection with `SeatGrid` and `LegendWidget`.
- **Advanced Seat Map (`AdvancedSeatMapScreen`):** High-capacity 50,000+ seat interactive canvas (`AdvancedSeatMapPainter`) backed by `QuadTreeNode` spatial indexing.

## 4. Booking, Checkout & Wallet (`order_summary/`, `checkout/`, `payment_methods/`, `wallet/`)
- `OrderSummaryScreen` and `CheckoutScreen` with reservation countdown timer.
- `PaymentMethodsScreen` and `WalletScreen` for payment method selection and balance/transaction UI.

## 5. Group Booking (`lib/screens/group_booking/`)
- `FriendSelectionScreen`, `SeatAssignmentScreen`, `SplitBillSummaryScreen`, and `PaymentTrackerScreen`.

## 6. Ticketing, QR & Resale (`tickets/`, `ticket_details/`, `transfer_ticket/`, `marketplace/`)
- `TicketsScreen` and `TicketDetailsScreen`.
- `EnhancedQRScreen`: 30-second rotating QR token display with `screen_brightness` control.
- `TransferTicketScreen`, `ListForResaleScreen`, and `ResaleMarketplaceScreen`.

## 7. Identity & Social (`nid_verification/`, `social/`, `notifications/`, `profile/`)
- `NidVerificationScreen`, `NidUploadScreen`, `NidDetailsFormScreen`.
- `FriendSyncSettingsScreen`, `NotificationsScreen`, `ProfileScreen`.

## 8. Organizer Dashboard (`lib/screens/dashboard/`)
- `DashboardHomeScreen`, `CreateEventScreen`, `MyEventsScreen`, `TicketSalesScreen`, `RevenueScreen`, `AnalyticsScreen`, `AttendeesScreen`, `AttendeeDetailsScreen`.
