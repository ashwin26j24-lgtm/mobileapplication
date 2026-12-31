# Testing & Verification Report — Askora

## Environment (Installed & Verified)

| Tool | Version / Path | Status |
| --- | --- | --- |
| `flutter` | `3.50.4` (stable) — `C:\src\flutter` | **PASS** |
| `dart` | `3.14.4` (stable) — `C:\src\flutter\bin\cache\dart-sdk` | **PASS** |
| `java` / `javac` | Temurin OpenJDK `17.0.21.1` — `C:\src\jdk17` | **PASS** |
| Android SDK | `C:\src\android-sdk` (`platform-tools`, `android-35`, `android-36`, `build-tools;36.0.0`, `cmake;3.22.1`) | **PASS** |

## Real Verification Results

| Check | Command | Result |
| --- | --- | --- |
| Static Analysis | `flutter analyze` | **PASS** — `No issues found! (ran in 7.0s)` |
| Unit & Widget Tests | `flutter test` | **PASS** — `31 / 31 All tests passed!` |
| Release APK Build | `flutter build apk --release` | **PASS** — `app-release.apk` (`48.7 MB`) |

## Fixes Applied During Verification

- `Source-Code/lib/services/password_hasher.dart` — Changed `var digest = utf8.encode(...)` to `List<int> digest = utf8.encode(...)` to fix Dart 3 `Uint8List` assignment error.
- `Source-Code/test/widget_test.dart` — Added `SharedPreferences.setMockInitialValues({})` in `setUp()`, realistic phone viewport size for scrollable dashboard/progress/nav tests, and `ensureVisible()` before tapping off-screen buttons.
- `Source-Code/test/widgets_smoke_test.dart` — Added `scrollUntilVisible()` for `Perfect Round` badge assertion.
