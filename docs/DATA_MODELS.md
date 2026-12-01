# Data Models — Event X (`lib/models/`)

| File | Purpose |
| :--- | :--- |
| `app_user.dart` | Authenticated user model (`AppUser`) and `UserRole` (`user`, `company`, `guest`). |
| `user_model.dart` | Extended user profile data. |
| `profile_models.dart` | Supporting models for profile menus, settings, and user stats. |
| `event_model.dart` | `Event` model and `dummyEvents` mock catalog. |
| `create_event_models.dart` | Form and ticket-tier models for `CreateEventScreen`. |
| `city_model.dart` | City/location data for `LocationSelectorSheet`. |
| `seat_model.dart` | Standard seat model (`Seat`, `SeatStatus`: available, selected, booked, vip). |
| `advanced_seat_model.dart` | `AdvancedSeat`, `AdvancedSeatType`, `VenueSection`, and `VenueLayout` for 50k+ seat venues. |
| `booking_data.dart` | `BookingData` encapsulating selected event, seats, subtotal, service fee, and total amount. |
| `group_booking_model.dart` | Group booking participants, seat assignments, and split payment tracking models. |
| `ticket_model.dart` | Digital ticket model for `TicketsScreen` and `TicketDetailsScreen`. |
| `resale_ticket_model.dart` | Resale marketplace listing model. |
| `attendee_model.dart` | `Attendee` and `CheckInStatus` (`checkedIn`, `notCheckedIn`) used by dashboard and `CSVExporter`. |
| `analytics_model.dart` | Sales, revenue, and chart data models for `AnalyticsScreen` and `RevenueScreen`. |
