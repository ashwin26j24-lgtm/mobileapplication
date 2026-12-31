# Testing & Static Audit Report — Askora

## Environment Check

| Tool | Status | Notes |
| --- | --- | --- |
| `flutter` | **NOT INSTALLED** | Not found in `PATH`; `flutter analyze` and `flutter test` could not be executed locally |
| `dart` | **NOT INSTALLED** | Not found in `PATH` |
| `python` | **PASS** | Used for automated static audit script |

## Static Audit Results (Executed)

| Check | Result |
| --- | --- |
| Dart source & test files scanned | 87 files *(including new `services_test.dart` and `widgets_smoke_test.dart`)* |
| Relative `import` / `export` resolution | PASS (0 broken) |
| Bracket / parenthesis / brace balance | PASS (0 mismatches) |
| Barrel exports (`models`, `screens`, `services`, `widgets`, `database`, `theme`) | PASS (0 missing) |
| Legacy references (`rainwater`, `civquiz`, deprecated APIs) | PASS (0 found) |
| `QuestionsDatabase` integrity (`105` questions) | PASS (105 unique IDs, valid `correctIndex`, non-empty explanations) |

## Test Files Provided

- `Source-Code/test/widget_test.dart` — Core app flow, dashboard, session feedback, checklist, bookmarks, progress, achievements, localization, and 5-tab navigation.
- `Source-Code/test/services_test.dart` — Unit tests for `PasswordHasher`, `QuestionsDatabase`, `ChecklistService`, `LearningActivityService`, and `LocalizationService`.
- `Source-Code/test/widgets_smoke_test.dart` — Smoke tests for `TelephoneConversationsScreen`, `QuestionFormationScreen`, `PrepositionPracticeScreen`, `LearningActivitiesScreen`, `PracticeSetupScreen`, and `AchievementsScreen`.

## Commands to Run Locally (Once Flutter Is Installed)

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
```
