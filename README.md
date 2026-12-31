# Sourceva

Flutter + Dart Android project setup for **Sourceva** (App ID: `509`).

## App Configuration

- **App Name:** Sourceva
- **Package / Application ID:** `com.sourceva.app`
- **App ID:** `509`
- **Platform:** Android
- **Storage:** SQLite (`sqflite`) + local JSON (`assets/data/seed.json`)

## Folder Structure

```text
sourceva/
├── android/                  # Android configuration (com.sourceva.app)
├── assets/
│   └── data/
│       └── seed.json         # Local JSON seed data
├── lib/
│   ├── data/                 # SQLite database & local JSON data loaders
│   ├── models/               # Data models with Map/JSON serialization
│   ├── screens/              # App screens / pages
│   ├── services/             # Business & persistence coordination services
│   ├── utils/                # Constants, theme, and shared helpers
│   ├── widgets/              # Reusable UI components
│   └── main.dart             # Application entrypoint
├── test/
│   └── widget_test.dart      # Basic smoke test
├── analysis_options.yaml
└── pubspec.yaml
```

## Getting Started

1. Ensure Flutter SDK and Android SDK are installed and available on `PATH`.
2. From `sourceva/`, run:
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   flutter run
   ```
3. If your local Flutter install requires Gradle wrapper binaries (`gradlew`, `gradlew.bat`, `gradle-wrapper.jar`), run:
   ```bash
   flutter create --platforms android --org com.sourceva --project-name sourceva .
   ```
   Review any overwritten starter files after running `flutter create` (keep `lib/`, `pubspec.yaml`, and `assets/`).
