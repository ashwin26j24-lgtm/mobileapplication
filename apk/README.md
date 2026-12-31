# Release APK — Askora (`v1.0.0`)

## Build Status

`flutter build apk --release` was attempted on this machine, but **Flutter SDK is not installed / not in `PATH`**, so no release `.apk` binary was generated in this environment.

## How to Build Locally

Once Flutter SDK and Android SDK are installed and configured:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

### Expected Output Location

After the build succeeds, Flutter writes the release APK to:

```text
Source-Code/build/app/outputs/flutter-apk/app-release.apk
```

Copy it here if you want to keep a local release archive:

```powershell
Copy-Item Source-Code\build\app\outputs\flutter-apk\app-release.apk apk\askora-1.0.0.apk
```

*(Note: Keep `.apk` / `.aab` binaries untracked in Git unless explicitly needed, to avoid large repository warnings.)*
