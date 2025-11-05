
# Flutter MVVM Sample

This repository is a small Flutter sample demonstrating a minimal Model-View-ViewModel (MVVM) architecture. It's intended as a compact reference for structuring Flutter apps with a separation between UI (Views), state/business logic (ViewModels), and plain data objects (Models).

## Highlights

- Minimal, easy-to-follow MVVM layout
- Example uses a simple counter (see `lib/models`, `lib/viewmodels`, `lib/views`)
- Ready for Android, iOS, macOS, Linux, Windows and Web

## Prerequisites

- Flutter SDK (stable channel) installed. See https://flutter.dev/docs/get-started/install
- Platform-specific toolchains if you plan to run on specific platforms (Android SDK, Xcode for iOS/macOS, etc.)
- Basic knowledge of Flutter and Dart

## Getting started

1. Open a terminal at the repository root:

```bash
cd /path/to/flutter_mvvm_sample
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app on your preferred device or emulator (examples below).

## Run on platforms

- Run on the default connected device/emulator:

```bash
flutter run
```

- Run on a specific device (replace DEVICE_ID with `flutter devices` output):

```bash
flutter run -d DEVICE_ID
```

- Run on iOS simulator (macOS):

```bash
flutter run -d ios
```

- Run on Android emulator or device:

```bash
flutter run -d android
```

- Run on macOS desktop:

```bash
flutter run -d macos
```

- Run on web (Chrome):

```bash
flutter run -d chrome
```

## Project structure

```
flutter_mvvm_sample/
├── android/                    # Android platform files
│   ├── app/
│   │   ├── build.gradle.kts
│   │   └── src/
│   ├── build.gradle.kts
│   ├── gradle.properties
│   ├── settings.gradle.kts
│   └── ...
├── ios/                        # iOS platform files
│   ├── Runner/
│   │   ├── AppDelegate.swift
│   │   ├── Info.plist
│   │   └── Assets.xcassets/
│   ├── Runner.xcodeproj/
│   └── Runner.xcworkspace/
├── macos/                      # macOS platform files
│   ├── Runner/
│   │   ├── AppDelegate.swift
│   │   ├── MainFlutterWindow.swift
│   │   └── ...
│   └── Runner.xcodeproj/
├── linux/                      # Linux platform files
│   ├── CMakeLists.txt
│   └── ...
├── windows/                    # Windows platform files
│   ├── CMakeLists.txt
│   └── ...
├── web/                        # Web platform files
│   ├── index.html
│   ├── manifest.json
│   └── icons/
├── lib/                        # Main application code
│   ├── main.dart               # App entry point
│   ├── models/                 # Data models
│   │   └── counter_model.dart  # Example: Counter model
│   ├── viewmodels/             # Business logic & state
│   │   └── counter_viewmodel.dart
│   └── views/                  # UI layer
│       ├── pages/              # Full-screen pages
│       └── widgets/            # Reusable widgets
├── test/                       # Unit and widget tests
├── build/                      # Build artifacts (generated)
├── pubspec.yaml                # Project metadata & dependencies
├── pubspec.lock                # Locked dependency versions
├── analysis_options.yaml       # Dart analyzer configuration
└── README.md                   # This file
```

**Key directories explained:**

- `lib/` — All Dart application code lives here
  - `main.dart` — Entry point for the app
  - `models/` — Plain data classes (no UI logic)
  - `viewmodels/` — State management and business logic (often using ChangeNotifier or similar)
  - `views/` — Flutter widgets organized into pages and reusable widgets
- `android/`, `ios/`, `macos/`, `linux/`, `windows/`, `web/` — Platform-specific code and configurations
- `test/` — Unit tests, widget tests, and integration tests
- `build/` — Generated build outputs (ignored in version control)
- `pubspec.yaml` — Defines project name, version, dependencies, assets, and more

This sample intentionally keeps code small so you can follow MVVM patterns easily.
