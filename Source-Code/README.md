# Source-Code/

The **Askora** Flutter application lives here (`com.example.askora`). All `flutter` commands run from this folder.

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Offline-First Setup

- App name: `Askora`
- Package ID: `com.example.askora`
- Local storage dependency: `shared_preferences`
- Main Android manifest requests no `INTERNET` permission.
