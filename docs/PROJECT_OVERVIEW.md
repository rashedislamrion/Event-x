# Project Overview — Event X (`flutter_event_x`)

## Summary
**Event X** is a cross-platform Flutter application designed for event discovery, interactive seat booking, collaborative group ticketing, digital QR passes, peer-to-peer ticket resale, and organizer analytics.

## Target Users
1. **Attendees (Users):** Discover events, book individual or group seats, manage digital QR tickets, transfer/resell tickets, and manage wallet/payment methods.
2. **Organizers (Company):** Create and publish events, monitor ticket sales and revenue trends, analyze audience metrics, and export attendee lists.
3. **Guests:** Browse the event feed and explore listings without logging in.

## Current Project State
- **Architecture:** Client-side Flutter application using `Provider` (`UserProvider`) for user/role state and local mock data models for events, venues, tickets, and analytics.
- **Persistence:** Event creation drafts are persisted locally via `DraftManager` (`SharedPreferences`).
- **Multi-Platform Support:** Configured for Android, iOS, Web, macOS, Linux, and Windows.
