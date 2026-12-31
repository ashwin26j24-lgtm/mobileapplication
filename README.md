# Askora

> **Platform:** Android (Flutter & Dart, Offline-First)  
> **Package ID:** `com.example.askora`  
> **Version:** `1.0.0`  
> **Status:** In Progress (Phase 14 of 25)

---

## Overview

**Askora** is an offline-first Android application built with Flutter and Dart. It is built incrementally across 25 steps tracked in [PROMPTS.md](PROMPTS.md) using a two-commit progression workflow (primary commit + separate `docs(changelog)` commit) documented in [CHANGELOG.md](CHANGELOG.md).

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`, indigo/teal design system, custom typography & spacing tokens) |
| **Local Storage** | `shared_preferences` |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (2 commits per step: change + changelog) |

---

## Project Structure

```text
.
├── Source-Code/        # Askora Flutter app (lib/, android/, web/, test/, pubspec.yaml)
├── apk/                # Release APK output folder
├── assets/             # App screenshots & optional icon
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Repository workflow setup
├── PROMPTS.md          # 25-step prompt progression log
├── CHANGELOG.md        # Two-commit progression history
└── README.md           # Project overview
```

---

## Getting Started

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
```
