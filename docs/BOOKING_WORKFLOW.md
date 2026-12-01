# Booking Workflow — Event X

1. **Event Discovery (`HomeFeedScreen` / `ExploreScreen`):**
   - Users browse events in the vertical feed or search/filter by category and city (`LocationSelectorSheet`).
2. **Event Details (`EventDetailsScreen`):**
   - Displays event banner, date, time, venue, price, and `WhosComingSection`.
   - Tapping **Get Tickets** routes to seat selection.
3. **Seat Selection (`SeatSelectionScreen` / `AdvancedSeatMapScreen`):**
   - Users select available seats (General, VIP, or Premium).
4. **Order Summary (`OrderSummaryScreen`):**
   - Aggregates `BookingData` (event, selected seats, subtotal, service fee, total amount).
5. **Timed Checkout (`CheckoutScreen`):**
   - Displays a reservation countdown timer, payment method selection (`PaymentMethodsScreen` / `WalletScreen`), and confirms the booking into digital tickets.
   - *Note:* Payment processing is currently simulated client-side with mock data.
