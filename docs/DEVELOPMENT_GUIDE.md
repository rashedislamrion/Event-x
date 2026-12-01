# Development Guide — Event X (`flutter_event_x`)

## Prerequisites
- **Flutter SDK:** 3.x (tested on Flutter 3.44.0)
- **Dart SDK:** `>=3.0.0 <4.0.0`
- **IDE:** VS Code or Android Studio / IntelliJ with Flutter & Dart plugins

## Setup
```bash
git clone https://github.com/rashedislamrion/Event-x.git
cd Event-x
flutter pub get
```

## Running the App
```bash
# Run on connected device or emulator
flutter run

# Run on Chrome (Web)
flutter run -d chrome
```

## Code Quality
```bash
# Static analysis (uses analysis_options.yaml / flutter_lints)
flutter analyze

# Run tests
flutter test
```

## Local Draft Persistence
`CreateEventScreen` uses `DraftManager` (`SharedPreferences` key `event_draft`) to save and restore event creation drafts locally.
