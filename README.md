# Event X (`flutter_event_x`)

**Discover, Book, Split, and Resell — A Modern Flutter Event Management, Interactive Seat-Selection, and Ticketing Marketplace.**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.0.0%20%3C4.0.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 1. Project Overview

**Event X** (`flutter_event_x`) is a cross-platform Flutter application for event discovery, interactive venue seat booking, group ticket splitting, digital QR ticketing, peer-to-peer ticket resale, and organizer analytics.

The application supports role-based navigation for **Standard Users**, **Event Organizers (Company)**, and **Guests**, built on a dark-themed Material 3 UI with `Provider` state management.

> **Implementation Scope Notice:** Event X is currently a **frontend/client-side application** powered by local mock data, `SharedPreferences` draft persistence, and client-side utilities. Backend APIs, live payment gateways, and server-side authentication/verification are **not yet integrated**.

---

## 2. Problem Statement

Traditional event ticketing apps often suffer from:
- Static, unengaging event discovery lists.
- Laggy seat maps when rendering large stadium or concert venues (50,000+ seats).
- Friction when booking with friends (one person pays everything and chases repayments manually).
- Unregulated or unsafe secondary ticket resale without structured listing workflows.
- Disconnected organizer tools for tracking sales, revenue, and attendees.

---

## 3. Project Vision

Event X aims to unify **social-style event discovery**, **high-performance spatial seat selection**, **collaborative group booking**, **smart digital QR ticketing**, and **organizer analytics** inside a single, responsive Flutter codebase.

---

## 4. Core Features (Status Breakdown)

### Implemented (Client-Side UI & Local Logic)
- **Role-Based Authentication Flow:** Login/Sign-up UI with User, Company (Organizer), and Guest mode switching via `UserProvider`.
- **TikTok-Style Home Feed:** Vertical `PageView` event discovery with likes, comments bottom sheet, and quick ticket CTAs.
- **Explore & Location Discovery:** Search/category filtering (`ExploreScreen`), city/location selector (`LocationSelectorSheet`), and `FavoritesScreen`.
- **Event Details & Social Proof:** Event metadata, venue details, and `WhosComingSection`.
- **Standard & Advanced Seat Selection:** Grid-based seat selection (`SeatSelectionScreen`) plus a 50,000+ seat interactive canvas (`AdvancedSeatMapScreen`) using `QuadTreeNode` spatial indexing and `VenueLayoutGenerator`.
- **Order Summary & Timed Checkout:** Reservation countdown timer, `OrderSummaryScreen`, `CheckoutScreen`, `PaymentMethodsScreen`, and `WalletScreen`.
- **Group Booking & Split Bill:** Friend selection, per-friend seat assignment, split bill calculation, and payment tracking UI.
- **Digital Tickets & Enhanced QR:** Ticket wallet, `EnhancedQRScreen` with 30-second rotating client-side QR payloads and automatic screen brightness boost (`screen_brightness`), plus `WhatsAppTicketService` deep-link sharing.
- **Ticket Transfer & Resale Marketplace:** `TransferTicketScreen`, `ListForResaleScreen`, and `ResaleMarketplaceScreen`.
- **NID Verification Flow:** Multi-step identity verification UI (`NidVerificationScreen`, `NidUploadScreen`, `NidDetailsFormScreen`).
- **Organizer Dashboard:** Event creation (`CreateEventScreen` with `DraftManager` local persistence), `MyEventsScreen`, `TicketSalesScreen`, `RevenueScreen`, `AnalyticsScreen` (`fl_chart`), `AttendeesScreen`, and `CSVExporter`.

### Partially Implemented / Mocked
- **Authentication, Payments, Wallet, & NID Verification:** UI flows and state transitions are implemented locally using mock data; no live backend API, database, or payment gateway is connected.
- **QR Validation & Anti-Scalping:** Rotating QR token format (`EVENTX:<ticketId>:<token>`) is generated locally; server-side cryptographic signing and scanner validation are not yet present.

### Planned
- REST/GraphQL or Firebase backend integration for real-time inventory, auth, and transactions.
- Live payment gateway integration (e.g., SSLCommerz / Stripe).
- Server-side NID verification and cryptographic QR ticket validation.
- Push notifications and real-time friend sync.

---

## 5. User Roles

| Role | Access & Capabilities |
| :--- | :--- |
| **Guest** | Browse `HomeFeedScreen` and `ExploreScreen`; prompted to log in when accessing `Tickets` or `Profile`. |
| **User** | Full attendee experience: book seats, group booking, split bills, digital QR tickets, transfer/resell tickets, wallet, and NID verification. |
| **Company (Organizer)** | All User capabilities plus the **Dashboard** tab (`DashboardHomeScreen`) for event creation, revenue/analytics charts, ticket sales, and attendee management. |

---

## 6. User Journey

```
LoginScreen (User / Company / Guest)
  └── MainScreen (IndexedStack + Role-Based BottomNavigationBar)
        ├── For You (HomeFeedScreen) ──► EventDetailsScreen ──► SeatSelection / AdvancedSeatMap
        ├── Explore (ExploreScreen)  ──► LocationSelector   ──► OrderSummary ──► Checkout ──► Tickets
        ├── Tickets (TicketsScreen)  ──► EnhancedQR / Transfer / ListForResale
        ├── Dashboard (Company only) ──► CreateEvent / MyEvents / Revenue / Analytics / Attendees
        └── Profile (ProfileScreen)  ──► Wallet / PaymentMethods / NID Verification / Favorites
```

---

## 7. Event Discovery & Booking Workflow

1. Discover events via vertical feed (`HomeFeedScreen`) or search/categories (`ExploreScreen`).
2. Filter by city via `LocationSelectorSheet` or save to `FavoritesScreen`.
3. Inspect details on `EventDetailsScreen` and tap **Get Tickets**.
4. Choose seats on `SeatSelectionScreen` or `AdvancedSeatMapScreen`.
5. Review breakdown on `OrderSummaryScreen` and complete timed reservation on `CheckoutScreen`.
6. See [docs/BOOKING_WORKFLOW.md](docs/BOOKING_WORKFLOW.md) for full details.

---

## 8. Seat Selection Architecture

- **Standard Venues (`SeatSelectionScreen`):** Row/column grid (`SeatGrid`, `LegendWidget`) supporting Available, Selected, Booked, and VIP states.
- **Large Stadium Venues (`AdvancedSeatMapScreen`):** Uses `VenueLayoutGenerator` (50,000+ seats across VIP, Premium, and Regular sections) rendered on a `CustomPainter` canvas (`AdvancedSeatMapPainter`) with `QuadTreeNode` spatial indexing for `O(log N)` touch hit-testing.
- See [docs/SEAT_SELECTION.md](docs/SEAT_SELECTION.md) for details.

---

## 9. Group Booking & Split Payment Workflow

1. Select friends in `FriendSelectionScreen`.
2. Assign specific seats to each participant in `SeatAssignmentScreen`.
3. Review per-person cost breakdown in `SplitBillSummaryScreen`.
4. Track individual payment statuses in `PaymentTrackerScreen`.
5. See [docs/GROUP_BOOKING.md](docs/GROUP_BOOKING.md).

---

## 10. Digital Ticket, QR, & Resale Marketplace

- **Enhanced QR (`EnhancedQRScreen`):** Displays ticket QR via `qr_flutter`, rotates token every 30 seconds (`EVENTX:<ticketId>:<token>`), and boosts screen brightness via `screen_brightness`.
- **WhatsApp Sharing (`WhatsAppTicketService`):** Formats ticket details and launches `whatsapp://send` via `url_launcher`.
- **Transfer & Resale:** Users can transfer tickets (`TransferTicketScreen`) or list them on `ResaleMarketplaceScreen` via `ListForResaleScreen`.
- See [docs/TICKETING_AND_RESALE.md](docs/TICKETING_AND_RESALE.md).

---

## 11. Organizer Dashboard & Analytics

Company accounts unlock the **Dashboard** tab (`DashboardHomeScreen`):
- **Event Creation (`CreateEventScreen`):** Multi-field event builder with local draft auto-save/restore (`DraftManager` + `SharedPreferences`).
- **Analytics & Revenue (`AnalyticsScreen`, `RevenueScreen`, `TicketSalesScreen`):** Interactive charts powered by `fl_chart`.
- **Attendee Management (`AttendeesScreen`, `AttendeeDetailsScreen`):** Search/inspect attendees and export attendee lists to CSV via `CSVExporter`.

---

## 12. Technology Stack

| Category | Packages / Technologies |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart (`>=3.0.0 <4.0.0`) |
| **State Management** | `provider` (`UserProvider`) |
| **UI, Fonts & Animation** | `google_fonts`, `flutter_animate`, `shimmer`, `flutter_svg`, `cached_network_image` |
| **Charts** | `fl_chart` |
| **QR & Device** | `qr_flutter`, `screen_brightness`, `image_picker` |
| **Storage & Sharing** | `shared_preferences`, `share_plus`, `url_launcher`, `intl` |

---

## 13. Architecture Overview

Event X follows a feature-organized layered structure:
- **State (`lib/providers/`):** `UserProvider` (`ChangeNotifier`) manages current user session and role (`user`, `company`, `guest`).
- **Models (`lib/models/`):** Strongly-typed Dart models for events, seats, bookings, group bookings, tickets, resale listings, attendees, analytics, and users.
- **Screens (`lib/screens/`):** Feature-grouped UI screens with co-located `widgets/` subdirectories.
- **Utils (`lib/utils/`):** Spatial indexing (`QuadTreeNode`), procedural venue generation (`VenueLayoutGenerator`), draft persistence (`DraftManager`), CSV generation (`CSVExporter`), and WhatsApp deep-linking (`WhatsAppTicketService`).
- **Theme (`lib/theme/`):** Centralized dark theme, gradients, glassmorphism decorations, and `Inter` typography (`app_theme.dart`).

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for more.

---

## 14. Folder Structure

```text
Event-x/
├── android/                  # Android native project & Gradle config
├── ios/                      # iOS native project & CocoaPods config
├── web/                      # Web entry & manifest
├── macos/                    # macOS desktop runner
├── linux/                    # Linux desktop runner
├── windows/                  # Windows desktop runner
├── lib/
│   ├── main.dart             # App entry point & routes
│   ├── main_screen.dart      # Role-based bottom navigation shell
│   ├── theme/                # AppColors, AppTypography, AppDecoration
│   ├── providers/            # UserProvider (ChangeNotifier)
│   ├── models/               # 14 domain & UI data models
│   ├── utils/                # QuadTree, VenueLayoutGenerator, DraftManager, CSVExporter, WhatsAppTicketService
│   └── screens/              # 20+ feature modules (auth, home_feed, explore, seat_selection, group_booking, checkout, tickets, marketplace, dashboard, nid_verification, wallet, profile, etc.)
├── test/                     # Widget tests
├── docs/                     # Detailed technical documentation
├── pubspec.yaml              # Package dependencies & SDK constraints
├── pubspec.lock              # Locked dependency versions
├── analysis_options.yaml     # Dart analyzer & flutter_lints config
└── .env.example              # Environment variable template
```

---

## 15. Screenshots

> Screenshots are not yet committed to the repository. Contributions adding UI previews under `docs/images/` are welcome.

---

## 16. Installation, Setup & Running

### Prerequisites
- Flutter SDK (tested with Flutter 3.44.0 / Dart `>=3.0.0 <4.0.0`)
- Android Studio / Xcode / VS Code

### Setup
```bash
git clone https://github.com/rashedislamrion/Event-x.git
cd Event-x
flutter pub get
```

### Run the Application
```bash
flutter run
```

### Build (Android Debug APK)
```bash
flutter build apk --debug
```

### Static Analysis & Tests
```bash
flutter analyze
flutter test
```

See [docs/DEVELOPMENT_GUIDE.md](docs/DEVELOPMENT_GUIDE.md) and [docs/BUILD_GUIDE.md](docs/BUILD_GUIDE.md) for platform-specific instructions.

---

## 17. Environment Configuration

Copy `.env.example` to `.env` when configuring future backend or gateway endpoints:
```bash
cp .env.example .env
```
Never commit `.env`, signing keystores (`*.jks`, `*.keystore`), or `android/key.properties`.

---

## 18. Documentation Index

- [Project Overview](docs/PROJECT_OVERVIEW.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Features](docs/FEATURES.md)
- [Data Models](docs/DATA_MODELS.md)
- [Booking Workflow](docs/BOOKING_WORKFLOW.md)
- [Seat Selection](docs/SEAT_SELECTION.md)
- [Group Booking](docs/GROUP_BOOKING.md)
- [Ticketing & Resale](docs/TICKETING_AND_RESALE.md)
- [Development Guide](docs/DEVELOPMENT_GUIDE.md)
- [Build Guide](docs/BUILD_GUIDE.md)
- [Security & Privacy](docs/SECURITY_AND_PRIVACY.md)

---

## 19. Contributing, Security & License

- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- **Security:** See [SECURITY.md](SECURITY.md).
- **Changelog:** See [CHANGELOG.md](CHANGELOG.md).
- **License:** Distributed under the **MIT License** — see [LICENSE](LICENSE). Third-party packages and external assets remain under their respective licenses.

---

## 20. Developer Information

- **Developer:** Rashed Islam Rion
- **GitHub:** [@rashedislamrion](https://github.com/rashedislamrion)
- **Repository:** [https://github.com/rashedislamrion/Event-x](https://github.com/rashedislamrion/Event-x)

---

## 21. Roadmap

- [ ] Connect REST/GraphQL or Firebase backend for live events and ticket inventory
- [ ] Integrate production payment gateways (SSLCommerz / Stripe)
- [ ] Add server-side cryptographic QR validation and check-in scanner
- [ ] Implement server-backed NID verification
- [ ] Expand unit, widget, and integration test coverage
