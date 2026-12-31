# Askora

> **Platform:** Android (Flutter & Dart, Offline-First)  
> **Package ID:** `com.example.askora`  
> **Version:** `1.0.0`  
> **Status:** All 25 Phases Completed *(release APK build pending local Flutter SDK)*

---

## Overview

**Askora** is an offline-first English learning and communication practice Android application built with Flutter and Dart. It runs locally without requiring an internet connection or cloud backend.

All 25 development phases are tracked in [PROMPTS.md](PROMPTS.md), with commit-by-commit progression in [CHANGELOG.md](CHANGELOG.md) and static audit details in [TESTING_REPORT.md](TESTING_REPORT.md).

---

## Key Features

- **Design System:** Modern Material 3 indigo/teal palette, custom offline typography, spacing tokens, and light/dark/system themes.
- **Startup & Auth:** Animated `AskoraLogo` splash screen, 3-screen swipeable onboarding, local salted SHA-256 account registration/login, and guest access.
- **Five-Tab Navigation:** **Home**, **Learn**, **Practice**, **Progress**, and **Profile**.
- **Home Dashboard:** Personalized welcome message, profile shortcut, learning progress summary, interactive daily activities, and recent topics.
- **8 English Learning Categories & Communication Guides:** Searchable categories with level filters, detailed communication lessons (explanations, before/after examples, copyable phrases), and offline bookmarks.
- **Interactive Practice Suite:** Telephone conversations (dialogue + drills), question formation guide & exercises, preposition guide & fill-ins, four activity modes (fill-in-the-blanks, multiple choice, matching, sentence correction), and topic/difficulty practice setup.
- **105-Question Offline Database:** Unique English questions across grammar (25), prepositions (25), question formation (25), and communication (30) with answers and explanations.
- **Progress, Checklist & Achievements:** Offline practice score history, accuracy %, 7-day weekly progress bar chart, persistent 14-item learning checklist, and 8 unlockable badges.
- **Profile, Settings & Language Support:** Display name editing, theme switcher, confirmed progress reset, logout, and **English / Tamil (தமிழ்)** language support.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`, light/dark/system themes) |
| **Local Storage** | `shared_preferences` |
| **Localization** | Offline English & Tamil (`LocalizationService`) |
| **Testing & Quality** | `flutter_test`, `flutter analyze`, Python static audit |
| **Version Control** | Git, GitHub (2 commits per step: change + changelog → 51 total commits) |

---

## Build & Run Locally

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
flutter build apk --release
```

See [apk/README.md](apk/README.md) for expected release APK output paths.
