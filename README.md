## Gym App (Flutter)

A generalizable gym mobile application template built with Flutter. It contains multiple fitness-related screens, video playback for exercises, and a modern UI using the Poppins font family.

### Features
- Exercise categories (Abs, Back, Biceps, Chest, Glute, Legs, Shoulder, Triceps)
- Training programs for men and women
- Exercise details and video playback
- Nutrition values and useful information
- About us and gym guide sections

---

### Setup
Requirements:
- Flutter SDK (Dart sdk: `>=3.0.0 <4.0.0`)
- Android Studio / Xcode
- Platform SDKs and a device/emulator

Install & run:
```bash
flutter pub get
flutter run
```

Ensure assets and fonts are correctly declared in `pubspec.yaml` (images, videos, Poppins fonts).

### Build
- Android (APK): `flutter build apk --release`
- Android (App Bundle): `flutter build appbundle --release`
- iOS: `flutter build ios --release`
- Web: `flutter build web`

---

### Project Structure
- `lib/main.dart`: App entry point
- `lib/constants/`: Theme and constants
- `lib/screens/`: Screens (home, training programs, exercise groups, nutrition values, guide, useful information, video player, splash, about us)
- `lib/widgets/`: Reusable widgets (e.g., menu button)
- `assets/images/`: Image assets
- `assets/videos/`: Video assets
- `assets/fonts/`: Poppins font files

### Dependencies
- UI: `cupertino_icons`
- Media: `video_player`

### Notes
- Do NOT commit platform-specific signing keys or local properties. Use a proper `.gitignore`.
- Build outputs (e.g., `build/`) and IDE artifacts should be excluded from version control.
