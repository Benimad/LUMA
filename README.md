# Petaly

Flutter cycle-tracking application for iOS and Android. User data is currently stored locally on the device.

## Project structure

- `lib/domain/` contains the cycle calculations, data entities and repository contract. It does not depend on Flutter or a storage provider.
- `lib/data/` implements the repository using SharedPreferences, preserving the existing preference keys and formats.
- `lib/application/` contains the app state and coordinates domain logic and persistence through the repository contract.
- `lib/screens/`, `lib/widgets/` and `lib/theme/` contain the current presentation layer.
- `lib/main.dart` assembles the repository and state before starting the UI.
- `lib/app_state.dart` and `lib/cycle_engine.dart` are compatibility exports for existing callers while presentation code is migrated.

The current UI still uses a shared `AppState` and is not yet divided into independent feature modules. Add features incrementally, keeping storage-specific code out of the domain and presentation layers.

## Run and verify

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

Product and design decisions live in `design/BRIEF.md` and `design/DESIGN.md`.
