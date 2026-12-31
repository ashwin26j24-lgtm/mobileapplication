import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'models/models.dart';
import 'screens/screens.dart';
import 'services/services.dart';
import 'theme/theme.dart';

class AskoraApp extends StatefulWidget {
  const AskoraApp({
    super.key,
    this.showSplash = true,
    this.showOnboarding,
    this.showAuth,
    this.preferencesService = const PreferencesService(),
    this.authService = const AuthService(),
    this.progressService = const ProgressService(),
    this.checklistService = const ChecklistService(),
  });

  final bool showSplash;
  final bool? showOnboarding;
  final bool? showAuth;
  final PreferencesService preferencesService;
  final AuthService authService;
  final ProgressService progressService;
  final ChecklistService checklistService;

  @override
  State<AskoraApp> createState() => _AskoraAppState();
}

class _AskoraAppState extends State<AskoraApp> {
  ThemeMode _themeMode = ThemeMode.system;
  AppLanguage _language = AppLanguage.english;
  late bool _showSplash;
  late bool _showOnboarding;
  late bool _showAuth;
  UserAccount? _currentUser;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;
    _showOnboarding = widget.showOnboarding ?? true;
    _showAuth = widget.showAuth ?? true;
    _loadInitialState();
  }

  Future<void> _loadInitialState() async {
    final savedTheme = await widget.preferencesService.loadThemeMode();
    final savedLanguage = await widget.preferencesService.loadLanguage();
    final completedOnboarding = widget.showOnboarding == null
        ? await widget.preferencesService.hasCompletedOnboarding()
        : !_showOnboarding;
    final savedUser =
        widget.showAuth == null ? await widget.authService.getCurrentUser() : null;

    if (!mounted) return;
    setState(() {
      _themeMode = savedTheme;
      _language = savedLanguage;
      if (widget.showOnboarding == null) {
        _showOnboarding = !completedOnboarding;
      }
      if (widget.showAuth == null && savedUser != null) {
        _currentUser = savedUser;
        _showAuth = false;
      }
    });
  }

  void _changeThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
    widget.preferencesService.saveThemeMode(mode);
  }

  void _changeLanguage(AppLanguage language) {
    setState(() => _language = language);
    widget.preferencesService.saveLanguage(language);
  }

  Future<void> _updateProfileName(String newName) async {
    final active = _currentUser;
    if (active == null) return;
    final updated = await widget.authService.updateProfileName(
      currentUser: active,
      newName: newName,
    );
    if (!mounted || updated == null) return;
    setState(() => _currentUser = updated);
  }

  Future<void> _resetLearningProgress() async {
    await widget.progressService.clearRecords();
    await widget.checklistService.clearCompletedIds();
  }

  void _finishOnboarding() {
    setState(() => _showOnboarding = false);
    widget.preferencesService.setOnboardingCompleted(true);
  }

  void _handleAuthenticated(UserAccount user) {
    setState(() {
      _currentUser = user;
      _showAuth = false;
      _selectedIndex = 0;
    });
  }

  Future<void> _handleSignOut() async {
    await widget.authService.signOut();
    if (!mounted) return;
    setState(() {
      _currentUser = null;
      _showAuth = true;
      _selectedIndex = 0;
    });
  }

  Widget _buildMainShell() {
    final destinations = <Widget>[
      HomeScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        onPractice: () => setState(() => _selectedIndex = 2),
        onOpenProgress: () => setState(() => _selectedIndex = 3),
        onOpenProfile: () => setState(() => _selectedIndex = 4),
        currentUser: _currentUser,
      ),
      LearnScreen(language: _language),
      const PracticeScreen(),
      const ProgressScreen(),
      ProfileScreen(
        currentUser: _currentUser,
        themeMode: _themeMode,
        language: _language,
        onThemeModeChanged: _changeThemeMode,
        onLanguageChanged: _changeLanguage,
        onEditProfileName: _updateProfileName,
        onResetProgress: _resetLearningProgress,
        onSignOut: _handleSignOut,
      ),
    ];

    return Scaffold(
      key: const ValueKey('main-shell'),
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: LocalizationService.tr(_language, 'tab_home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: LocalizationService.tr(_language, 'tab_learn'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: LocalizationService.tr(_language, 'tab_practice'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: LocalizationService.tr(_language, 'tab_progress'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: LocalizationService.tr(_language, 'tab_profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveScreen() {
    if (_showSplash) {
      return SplashScreen(
        key: const ValueKey('splash-screen'),
        onFinished: () => setState(() => _showSplash = false),
      );
    }
    if (_showOnboarding) {
      return OnboardingScreen(
        key: const ValueKey('onboarding-screen'),
        onFinished: _finishOnboarding,
      );
    }
    if (_showAuth) {
      return AuthScreen(
        key: const ValueKey('auth-screen'),
        authService: widget.authService,
        onAuthenticated: _handleAuthenticated,
      );
    }
    return _buildMainShell();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: _buildActiveScreen(),
      ),
    );
  }
}
