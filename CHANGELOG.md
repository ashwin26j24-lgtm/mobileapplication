# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [b536c9d] - 2026-12-31 15:03:22 IST

- **Progression**: `1ae0651` --> `c611c01` --> `b536c9d`
- **Old Commit Hash**: `1ae0651` (changelog commit: `c611c01`)
- **New Commit Hash**: `b536c9d`
- **Timestamp (IST)**: `2026-12-31 15:03:22 IST`
- **Commit Message**: `ci(android): add GitHub Actions workflow to build and upload release APK`

### Progression Summary
Added GitHub Actions workflow (.github/workflows/build-apk.yml) to run flutter pub get, analyze, test, and build apk --release.
Uploads app-release.apk as the askora-release-apk Actions artifact (30-day retention) on every push to main or manual trigger.

### Keylogger Report
No keylogger logs were read or committed for this CI workflow update.

---

## [1ae0651] - 2026-12-31 14:33:08 IST

- **Progression**: `46796a8` --> `c499304` --> `1ae0651`
- **Old Commit Hash**: `46796a8` (changelog commit: `c499304`)
- **New Commit Hash**: `1ae0651`
- **Timestamp (IST)**: `2026-12-31 14:33:08 IST`
- **Commit Message**: `fix(build): pass flutter analyze, 31/31 tests, and release APK build`

### Progression Summary
Installed Flutter 3.50.4 (Dart 3.14.4), Temurin JDK 17.0.21.1, and Android SDK 36 into C:\src\.
Fixed the single Uint8List type error in password_hasher.dart and viewport/mock setup in widget tests.
Verified flutter analyze (No issues found!) and flutter test (All 31 tests passed!).
Built release APK app-release.apk (48.71 MB) and copied to apk/askora-1.0.0.apk (ignored in Git).

### Keylogger Report
No keylogger logs were read or committed for this build verification.

---

## [46796a8] - 2026-12-31 13:15:51 IST

- **Progression**: `68ddff1` --> `616a31b` --> `46796a8`
- **Old Commit Hash**: `68ddff1` (changelog commit: `616a31b`)
- **New Commit Hash**: `46796a8`
- **Timestamp (IST)**: `2026-12-31 13:15:51 IST`
- **Commit Message**: `docs(release): finalize Askora docs and APK build instructions`

### Progression Summary
Phase 25 prompt: APK build - run flutter build apk --release and provide the APK location if build succeeds.
Attempted flutter build apk --release inside Source-Code/; stopped because Flutter SDK is not installed on this machine.
Updated apk/README.md with exact local build commands and expected output path (no APK binary fabricated).
Finalized README.md and PROMPTS.md completing all 25 phases (51 total commits).

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [68ddff1] - 2026-12-31 13:14:08 IST

- **Progression**: `1879277` --> `0acd193` --> `68ddff1`
- **Old Commit Hash**: `1879277` (changelog commit: `0acd193`)
- **New Commit Hash**: `68ddff1`
- **Timestamp (IST)**: `2026-12-31 13:14:08 IST`
- **Commit Message**: `test(askora): expand unit and widget test suite and add static audit report`

### Progression Summary
Phase 24 prompt: testing - test all application features and fix errors using flutter analyze and flutter test.
Confirmed flutter/dart CLI are not installed locally, so ran an automated Python static audit across all 87 Dart files (0 issues, 105 unique valid questions).
Added services_test.dart and widgets_smoke_test.dart covering core services and feature screens.
Added TESTING_REPORT.md documenting verified checks and local Flutter commands.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [1879277] - 2026-12-31 13:12:19 IST

- **Progression**: `4ab553b` --> `6730eb7` --> `1879277`
- **Old Commit Hash**: `4ab553b` (changelog commit: `6730eb7`)
- **New Commit Hash**: `1879277`
- **Timestamp (IST)**: `2026-12-31 13:12:19 IST`
- **Commit Message**: `feat(i18n): add English and Tamil language support for UI and learning content`

### Progression Summary
Phase 23 prompt: language support - add English and Tamil language options for the interface and learning content.
Added AppLanguage enum and offline LocalizationService with English/Tamil UI labels and Tamil category notes.
Persisted selected language in PreferencesService and added English/தமிழ் toggle in ProfileScreen.
Wired live translations into bottom navigation, ProfileScreen, LearnScreen, and LearningCategoryCard; updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [4ab553b] - 2026-12-31 13:11:01 IST

- **Progression**: `17f9882` --> `88af51b` --> `4ab553b`
- **Old Commit Hash**: `17f9882` (changelog commit: `88af51b`)
- **New Commit Hash**: `4ab553b`
- **Timestamp (IST)**: `2026-12-31 13:11:01 IST`
- **Commit Message**: `feat(profile): add profile editing, theme settings, logout, and progress reset`

### Progression Summary
Phase 22 prompt: profile and settings - add profile editing, theme settings, logout and progress reset.
Added UserAccount.copyWith, AuthService.updateProfileName, theme persistence in PreferencesService, and clear helpers in ProgressService and ChecklistService.
Upgraded ProfileScreen with edit-name dialog, System/Light/Dark theme toggle, confirmed progress reset, and Sign Out button.
Wired all settings into app.dart and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [17f9882] - 2026-12-31 13:09:42 IST

- **Progression**: `18dad7b` --> `7050953` --> `17f9882`
- **Old Commit Hash**: `18dad7b` (changelog commit: `7050953`)
- **New Commit Hash**: `17f9882`
- **Timestamp (IST)**: `2026-12-31 13:09:42 IST`
- **Commit Message**: `feat(achievements): award badges for completed lessons, high scores, and streaks`

### Progression Summary
Phase 21 prompt: achievements - award badges for completed lessons, high scores and learning streaks.
Added BadgeCategory and AchievementBadge models plus AchievementService with real streak calculation and 8 badges.
Built AchievementBadgeCard and filterable AchievementsScreen.
Wired Achievements into ProgressScreen and added unit tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [18dad7b] - 2026-12-31 13:08:06 IST

- **Progression**: `6623ec6` --> `a5f1156` --> `18dad7b`
- **Old Commit Hash**: `6623ec6` (changelog commit: `a5f1156`)
- **New Commit Hash**: `18dad7b`
- **Timestamp (IST)**: `2026-12-31 13:08:06 IST`
- **Commit Message**: `feat(progress): display completed lessons, scores, accuracy, and weekly chart`

### Progression Summary
Phase 20 prompt: progress tracking - display completed lessons, practice scores, accuracy, and weekly progress.
Added PracticeRecord and WeeklyDayStat models plus SharedPreferences-backed ProgressService.
Built WeeklyProgressChart widget and wired completed practice sessions to save scores automatically.
Upgraded ProgressScreen with overview metrics, weekly chart, recent scores, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [6623ec6] - 2026-12-31 13:06:55 IST

- **Progression**: `163f27e` --> `5e8b599` --> `6623ec6`
- **Old Commit Hash**: `163f27e` (changelog commit: `5e8b599`)
- **New Commit Hash**: `6623ec6`
- **Timestamp (IST)**: `2026-12-31 13:06:55 IST`
- **Commit Message**: `feat(bookmarks): add material search and persistent offline bookmarks`

### Progression Summary
Phase 19 prompt: search and bookmarks - allow users to search learning materials and save their favourite topics.
Added SharedPreferences-backed BookmarkService for offline favourites.
Added bookmark toggle controls to LearningCategoryCard and LessonDetailScreen.
Upgraded LearnScreen with lesson-wide search and bookmarks button, rebuilt SavedScreen, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [163f27e] - 2026-12-31 13:05:46 IST

- **Progression**: `6ff3df6` --> `51052db` --> `163f27e`
- **Old Commit Hash**: `6ff3df6` (changelog commit: `51052db`)
- **New Commit Hash**: `163f27e`
- **Timestamp (IST)**: `2026-12-31 13:05:46 IST`
- **Commit Message**: `feat(checklist): add interactive offline learning checklist for lessons and activities`

### Progression Summary
Phase 18 prompt: learning checklist - add interactive checklists to track completed lessons and activities.
Added ChecklistKind and ChecklistItem models plus SharedPreferences-backed ChecklistService (14 items).
Built LearningChecklistScreen with live progress bar, All/Lessons/Activities filters, and reset action.
Wired into ProgressScreen and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [6ff3df6] - 2026-12-31 13:04:33 IST

- **Progression**: `269b9de` --> `f014924` --> `6ff3df6`
- **Old Commit Hash**: `269b9de` (changelog commit: `f014924`)
- **New Commit Hash**: `6ff3df6`
- **Timestamp (IST)**: `2026-12-31 13:04:33 IST`
- **Commit Message**: `feat(practice): display one question at a time with immediate feedback`

### Progression Summary
Phase 17 prompt: interactive practice - display one question at a time with immediate answer feedback.
Added AnswerOptionTile (with A/B/C badges and animated state) and PracticeFeedbackBanner widgets.
Upgraded PracticeSessionScreen with live progress bar, score pill, AnimatedSwitcher transitions, and completion callback.
Added interactive session widget test and updated README.md and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [269b9de] - 2026-12-31 13:03:18 IST

- **Progression**: `2dedc6a` --> `505b40a` --> `269b9de`
- **Old Commit Hash**: `2dedc6a` (changelog commit: `505b40a`)
- **New Commit Hash**: `269b9de`
- **Timestamp (IST)**: `2026-12-31 13:03:18 IST`
- **Commit Message**: `feat(database): add 105 offline English questions with answers and explanations`

### Progression Summary
Phase 16 prompt: questions database - store at least 100 English learning questions with answers and explanations.
Added 105 unique offline questions across 4 banks: Grammar (25), Prepositions (25), Questions (25), and Communication (30).
Created QuestionsDatabase query helper and wired PracticeBankService to serve from the 105-question bank.
Added database integrity tests in widget_test.dart and updated README.md and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [2dedc6a] - 2026-12-31 13:00:28 IST

- **Progression**: `c918044` --> `425679d` --> `2dedc6a`
- **Old Commit Hash**: `c918044` (changelog commit: `425679d`)
- **New Commit Hash**: `2dedc6a`
- **Timestamp (IST)**: `2026-12-31 13:00:28 IST`
- **Commit Message**: `feat(practice): add topic and difficulty selection before practice sessions`

### Progression Summary
Phase 15 prompt: practice selection - allow users to select topics and difficulty levels before starting practice.
Added DifficultyLevel, PracticeTopicOption, PracticeQuestion, and PracticeConfig models.
Created PracticeBankService with 12 tagged questions across topics and difficulties.
Built PracticeSetupScreen and PracticeSessionScreen, wired into PracticeScreen, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [c918044] - 2026-12-31 12:58:15 IST

- **Progression**: `5934673` --> `d7929d5` --> `c918044`
- **Old Commit Hash**: `5934673` (changelog commit: `d7929d5`)
- **New Commit Hash**: `c918044`
- **Timestamp (IST)**: `2026-12-31 12:58:15 IST`
- **Commit Message**: `feat(activities): add fill-in-the-blanks, multiple choice, matching, and sentence correction`

### Progression Summary
Phase 14 prompt: learning activities - add fill-in-the-blanks, multiple choice, matching and sentence correction activities.
Added ActivityType and activity models plus LearningActivityService with four offline exercise banks.
Built LearningActivitiesScreen hub and interactive ActivityRunnerScreen for all four modes.
Wired into PracticeScreen and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [5934673] - 2026-12-31 12:55:32 IST

- **Progression**: `610b04e` --> `fc81c0a` --> `5934673`
- **Old Commit Hash**: `610b04e` (changelog commit: `fc81c0a`)
- **New Commit Hash**: `5934673`
- **Timestamp (IST)**: `2026-12-31 12:55:32 IST`
- **Commit Message**: `feat(practice): add preposition explanations, examples, and interactive drills`

### Progression Summary
Phase 13 prompt: preposition practice - explain prepositions with examples and interactive practice.
Added PrepositionRule, PrepositionGroup, and PrepositionExercise models in lib/models/.
Created PrepositionService with 4 preposition groups and 8 fill-in-the-blank exercises.
Added PrepositionPracticeScreen, wired into PracticeScreen, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [610b04e] - 2026-12-31 12:53:23 IST

- **Progression**: `64879cf` --> `85eff5f` --> `610b04e`
- **Old Commit Hash**: `64879cf` (changelog commit: `85eff5f`)
- **New Commit Hash**: `610b04e`
- **Timestamp (IST)**: `2026-12-31 12:53:23 IST`
- **Commit Message**: `feat(practice): add question formation guide, examples, and exercises`

### Progression Summary
Phase 12 prompt: question formation - teach users how to form English questions with examples and exercises.
Added QuestionPattern, QuestionExample, and QuestionExercise models in lib/models/.
Created QuestionFormationService with 4 core patterns and 6 interactive exercises.
Added QuestionFormationScreen, wired into PracticeScreen, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [64879cf] - 2026-12-31 12:51:12 IST

- **Progression**: `3f46095` --> `a4f66e1` --> `64879cf`
- **Old Commit Hash**: `3f46095` (changelog commit: `a4f66e1`)
- **New Commit Hash**: `64879cf`
- **Timestamp (IST)**: `2026-12-31 12:51:12 IST`
- **Commit Message**: `feat(practice): add telephone conversation examples and interactive drills`

### Progression Summary
Phase 11 prompt: telephone conversations - add practical telephone conversation examples and interactive practice.
Added PhoneScenario, DialogueLine, and PhonePracticeStep models plus PhoneScenarioService with 4 call scenarios.
Built TelephoneConversationsScreen and PhonePracticeScreen with Example dialogue view and interactive Practice mode.
Wired Telephone Conversations into PracticeScreen and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [3f46095] - 2026-12-31 12:48:27 IST

- **Progression**: `1c864b0` --> `f1ea15a` --> `3f46095`
- **Old Commit Hash**: `1c864b0` (changelog commit: `f1ea15a`)
- **New Commit Hash**: `3f46095`
- **Timestamp (IST)**: `2026-12-31 12:48:27 IST`
- **Commit Message**: `feat(guides): add Askora communication lessons with explanations, examples, and phrases`

### Progression Summary
Phase 10 prompt: communication guides - provide communication lessons with explanation, examples, and useful phrases.
Added CommunicationLesson and LessonExample models in lib/models/.
Created CommunicationLessonService with 8 offline English communication lessons mapped to all categories.
Added LessonDetailScreen with copyable useful phrases, wired LearnScreen navigation, and updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [1c864b0] - 2026-12-31 12:46:18 IST

- **Progression**: `e2ae18f` --> `8dc67ac` --> `1c864b0`
- **Old Commit Hash**: `e2ae18f` (changelog commit: `8dc67ac`)
- **New Commit Hash**: `1c864b0`
- **Timestamp (IST)**: `2026-12-31 12:46:18 IST`
- **Commit Message**: `feat(learn): organize English learning materials into eight categories`

### Progression Summary
Phase 9 prompt: learning categories - organize English learning materials into different categories.
Added LearningCategory model and LearningCategoryService with 8 English categories, search, and level filtering.
Added LearningCategoryCard and upgraded LearnScreen with search bar, level chips, and topic preview sheets.
Updated widget_test.dart, README.md, and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [e2ae18f] - 2026-12-31 12:44:04 IST

- **Progression**: `e48b8d5` --> `c6343c5` --> `e2ae18f`
- **Old Commit Hash**: `e48b8d5` (changelog commit: `c6343c5`)
- **New Commit Hash**: `e2ae18f`
- **Timestamp (IST)**: `2026-12-31 12:44:04 IST`
- **Commit Message**: `feat(home): add welcome message, daily activities, recent topics, progress, and profile shortcut`

### Progression Summary
Phase 8 prompt: home dashboard - display a welcome message, daily activities, recent topics, learning progress, and profile.
Added DailyActivity, RecentTopic, and LearningProgressSummary models in lib/models/.
Created DailyActivityCard, LearningProgressCard, and RecentTopicTile widgets in lib/widgets/.
Updated HomeScreen with profile shortcut, interactive daily activities, progress summary, and recent topics; updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [e48b8d5] - 2026-12-31 12:40:57 IST

- **Progression**: `61cdf19` --> `a37c335` --> `e48b8d5`
- **Old Commit Hash**: `61cdf19` (changelog commit: `a37c335`)
- **New Commit Hash**: `e48b8d5`
- **Timestamp (IST)**: `2026-12-31 12:40:57 IST`
- **Commit Message**: `feat(nav): add five tabs for Home, Learn, Practice, Progress, and Profile`

### Progression Summary
Phase 7 prompt: navigation - add five tabs for home, learn, practice, progress and profile.
Added LearnScreen, PracticeScreen, ProgressScreen, and ProfileScreen (with account card and sign-out).
Updated app.dart NavigationBar to five always-visible tabs and added quick actions on HomeScreen.
Updated widget_test.dart, README files, and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [61cdf19] - 2026-12-31 12:38:50 IST

- **Progression**: `6f199fc` --> `4229ee7` --> `61cdf19`
- **Old Commit Hash**: `6f199fc` (changelog commit: `4229ee7`)
- **New Commit Hash**: `61cdf19`
- **Timestamp (IST)**: `2026-12-31 12:38:50 IST`
- **Commit Message**: `feat(auth): add Askora local registration, login, and guest access`

### Progression Summary
Phase 6 prompt: login and registration - add local user registration, login and guest access.
Added UserAccount model, pure-Dart salted SHA-256 helper, and SharedPreferences-backed AuthService.
Built AuthScreen with Login/Register toggle, validation, password visibility controls, and Continue as Guest.
Wired session state into app.dart, HomeScreen, and AboutScreen (with Sign Out), updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [6f199fc] - 2026-12-31 12:35:11 IST

- **Progression**: `071aca2` --> `50d28ab` --> `6f199fc`
- **Old Commit Hash**: `071aca2` (changelog commit: `50d28ab`)
- **New Commit Hash**: `6f199fc`
- **Timestamp (IST)**: `2026-12-31 12:35:11 IST`
- **Commit Message**: `feat(onboarding): add 3-screen swipeable Askora onboarding with persistence`

### Progression Summary
Phase 5 prompt: onboarding - introduce learning materials, communication practice, and progress tracking through three swipeable screens.
Added OnboardingItem model and SharedPreferences-backed PreferencesService.
Created 3-screen swipeable OnboardingScreen with animated indicators, Skip, Next, and Get Started controls.
Wired SplashScreen -> OnboardingScreen -> MainShell flow in app.dart, updated tests and docs.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [071aca2] - 2026-12-31 12:30:55 IST

- **Progression**: `5ce806a` --> `d3e3726` --> `071aca2`
- **Old Commit Hash**: `5ce806a` (changelog commit: `d3e3726`)
- **New Commit Hash**: `071aca2`
- **Timestamp (IST)**: `2026-12-31 12:30:55 IST`
- **Commit Message**: `feat(splash): add animated Askora logo and splash screen`

### Progression Summary
Phase 4 prompt: splash screen - display the Askora logo and application name with a short animation.
Added custom-painted AskoraLogo widget using the indigo and teal brand palette.
Created animated SplashScreen with scale, fade, and slide transitions, tap-to-skip, and auto-transition.
Wired SplashScreen into app.dart, updated widget_test.dart, README.md, and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [5ce806a] - 2026-12-31 12:28:51 IST

- **Progression**: `188f397` --> `eb4c4a3` --> `5ce806a`
- **Old Commit Hash**: `188f397` (changelog commit: `eb4c4a3`)
- **New Commit Hash**: `5ce806a`
- **Timestamp (IST)**: `2026-12-31 12:28:51 IST`
- **Commit Message**: `feat(design): add modern indigo-teal Material 3 theme, typography, and layout tokens`

### Progression Summary
Phase 3 prompt: app design - create a consistent, modern, and attractive UI with suitable colours, fonts, and layouts.
Added AppColors (indigo/teal/neutral), AppSpacing tokens, and offline-safe AppTypography scale.
Upgraded AppTheme light/dark Material 3 schemes, added AskoraCard, and refined OfflineBadge, HomeScreen, and manifest colors.
Updated README.md and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [188f397] - 2026-12-31 12:26:49 IST

- **Progression**: `041a69e` --> `0d379b1` --> `188f397`
- **Old Commit Hash**: `041a69e` (changelog commit: `0d379b1`)
- **New Commit Hash**: `188f397`
- **Timestamp (IST)**: `2026-12-31 12:26:49 IST`
- **Commit Message**: `chore(structure): organize Askora lib into screens, models, widgets, services, and database`

### Progression Summary
Phase 2 prompt: folder structure - organize the project into screens, models, widgets, services and database folders.
Added lib/database/ with local_database.dart and barrel exports across screens/, models/, widgets/, services/, and database/.
Added reusable OfflineBadge widget and AskoraService stub, and updated app.dart and home_screen.dart imports.
Updated Source-Code/README.md, README.md, and PROMPTS.md.

### Keylogger Report
No keylogger logs were read or committed for this phase.

---

## [041a69e] - 2026-12-31 12:24:03 IST

- **Progression**: `5581d78` --> `041a69e`
- **Old Commit Hash**: `5581d78`
- **New Commit Hash**: `041a69e`
- **Timestamp (IST)**: `2026-12-31 12:24:03 IST`
- **Commit Message**: `feat(setup): initialize Askora offline Flutter Android project`

### Progression Summary
Phase 1 prompt: project setup - create Askora as an offline Android application using Flutter and Dart.
Initialized fresh Askora project (com.example.askora) in mobileapplication repository with clean starter template.
Configured pubspec.yaml, Android Gradle/Manifest, MainActivity, web metadata, Material 3 app shell, and widget test.
Added README.md, Source-Code/README.md, PROMPTS.md, and .gitignore rules excluding log files.

### Keylogger Report
No keylogger logs were read or committed for this fresh repository setup.

---
