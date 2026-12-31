# Release APK — Askora (`v1.0.0`)

## Build Status

**`flutter build apk --release` SUCCEEDED.**

- **Built APK:** `Source-Code/build/app/outputs/flutter-apk/app-release.apk`
- **Copied Archive:** `apk/askora-1.0.0.apk`
- **Size:** `48.7 MB` (universal release APK, tree-shaken Material Icons)
- **Toolchain:** Flutter `3.50.4` / Dart `3.14.4` / Temurin JDK `17.0.21.1` / Android SDK `36` (`C:\src\android-sdk`)

*(Note: `.apk` and `.aab` binaries are ignored in `.gitignore` so large build artifacts are not committed to GitHub.)*

## Rebuild Command

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
