# Architecture — Event X (`flutter_event_x`)

## High-Level Structure

```text
lib/
├── main.dart            # EventXApp root widget, MaterialApp, routes (/home, /login)
├── main_screen.dart     # MainScreen with IndexedStack & role-based BottomNavigationBar
├── theme/               # AppColors, AppTypography, AppDecoration (dark glassmorphism)
├── providers/           # UserProvider (ChangeNotifier)
├── models/              # Domain & UI data models
├── utils/               # Spatial indexing, venue generator, draft manager, CSV & WhatsApp helpers
└── screens/             # Feature-modularized screens and co-located widgets/
```

## State Management
- **Provider (`UserProvider`):** Wraps `MaterialApp` at the root in `lib/main.dart`.
- Tracks `_currentUser` (`AppUser?`) and exposes `isLoggedIn`, `isCompany`, `isGuest`, and `canAccessDashboard`.
- `MainScreen` listens to `UserProvider` to dynamically include the `DashboardHomeScreen` tab for `UserRole.company` and restrict `Tickets` / `Profile` tabs in `guestMode`.

## Navigation & Routing
- Initial route: `LoginScreen` (`/`).
- Named routes: `/home` (`MainScreen`), `/login` (`LoginScreen`).
- Tab navigation inside `MainScreen` uses `IndexedStack` to preserve tab state across switches.
- Feature flows (booking, seat selection, checkout, group booking, resale, dashboard sub-screens) use `Navigator.push`.

## Design System (`lib/theme/app_theme.dart`)
- Dark-mode-first palette (`backgroundStart: #0A0A0A`, `backgroundEnd: #121212`, `primaryBlue: #2979FF`, `cardGrey: #1A1A1A`).
- Typography powered by `GoogleFonts.inter()`.
- Reusable glassmorphism decoration (`AppDecoration.glassCard`) and glow shadows (`AppDecoration.blueGlow`).
