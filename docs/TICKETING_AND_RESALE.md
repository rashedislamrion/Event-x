# Digital Ticketing, QR & Resale Marketplace — Event X

## Digital Tickets & Rotating QR (`lib/screens/tickets/`)
- **`TicketsScreen` & `TicketDetailsScreen`:** View active and past tickets.
- **`EnhancedQRScreen`:**
  - Renders ticket QR codes using `qr_flutter`.
  - Generates a time-based rotating payload (`EVENTX:<ticketId>:<token>`) that refreshes every 30 seconds.
  - Automatically increases screen brightness via `screen_brightness` for reliable gate scanning.

## WhatsApp Ticket Sharing (`lib/utils/whatsapp_ticket_service.dart`)
- Formats `BookingData` (event title, date, time, venue, seats, payment summary) into a structured WhatsApp message.
- Launches `whatsapp://send` via `url_launcher`.

## Ticket Transfer & Resale Marketplace
- **`TransferTicketScreen`:** UI flow for transferring ticket ownership to another user.
- **`ListForResaleScreen`:** Allows ticket holders to list a ticket for resale.
- **`ResaleMarketplaceScreen` (`lib/screens/marketplace/`):** Browse and purchase peer-to-peer resale tickets (`ResaleTicket` model).
