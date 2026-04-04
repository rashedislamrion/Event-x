# Event-X Project Analysis Report

## Project Overview
**Event-X** is a modern Flutter-based mobile application designed for event discovery. The application features a vertical scrolling user interface, similar to popular social media "reels" (TikTok/Instagram), providing an immersive way to browse events.

## Architecture & Work Done
The project follows a clean Flutter architecture with clearly separated concerns:
- **Models**: `event_model.dart` defines the `Event` data structure and holds the mock data.
- **Screens**: `home_screen.dart` serves as the primary entry point, implementing the `PageView` for vertical scrolling.
- **Widgets**:
    - `EventCard`: The main UI component that displays full-screen event details, including images, interactive buttons (Like, Comment, Share), and a "Get Tickets" call-to-action.
    - `TopBar`: Handles location display and selection (currently mock).
    - `CategoryFilter`: Provides horizontal scrolling filters for event categories.

## Key Features Implemented
- [x] **Vertical Scroll Navigation**: Implemented via `PageView.builder` for an immersive experience.
- [x] **Interactive UI Elements**: Custom buttons for social interactions with visual feedback (like toggle).
- [x] **Event Details**: Integrated display of location, date, price, and event title.
- [x] **Theming**: Sleek dark-mode aesthetic with vibrant color highlights (Orange for dates, Blue for buttons).

## Built "Feet" (Feed Items)
Based on the project structure and source code:
- **Terminology**: The term "feet" is interpreted as **"Feed Items"** (as referenced in the `home_screen.dart` comments: `// Main Feed`).
- **Count**: There are currently **4 feed items** built and populated with mock data in the `dummyEvents` list within `lib/models/event_model.dart`.

### List of Built Items:
1. **Coke Studio Bangla Live** (Dhaka Army Stadium)
2. **Chayanaut Sangeet Sammelan** (Chayanaut Sanskriti Bhaban)
3. **Dhaka International Folk Fest** (Bangladesh Army Stadium)
4. **Stand-up Comedy Night** (NCC, Dhaka)

## Recommendations
- [ ] Connect the `CategoryFilter` logic to the `dummyEvents` list.
- [ ] Implement search functionality in the "Explore" tab.
- [ ] Add real backend integration for the "Tickets" and "Profile" sections.
