# Build Guide — Event X (`flutter_event_x`)

## Android
- **Application ID:** `com.example.flutter_event_x` (configured in `android/app/build.gradle.kts`)
- **Compile / Target SDK:** 36 (`multiDexEnabled = true`)
- **Debug APK:**
  ```bash
  flutter build apk --debug
  ```
- **Release APK / App Bundle:**
  Configure `android/key.properties` and release signing in `android/app/build.gradle.kts` before building:
  ```bash
  flutter build apk --release
  flutter build appbundle --release
  ```

## iOS & macOS
Ensure CocoaPods dependencies are installed:
```bash
flutter build ios --no-codesign
flutter build macos
```

## Web
```bash
flutter build web
```

## Linux & Windows
```bash
flutter build linux
flutter build windows
```
