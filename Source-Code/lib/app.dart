import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'screens/screens.dart';
import 'theme/theme.dart';

class AskoraApp extends StatefulWidget {
  const AskoraApp({super.key, this.showSplash = true});

  final bool showSplash;

  @override
  State<AskoraApp> createState() => _AskoraAppState();
}

class _AskoraAppState extends State<AskoraApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  late bool _showSplash;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;
  }

  Widget _buildMainShell() {
    final destinations = <Widget>[
      HomeScreen(onExplore: () => setState(() => _selectedIndex = 1)),
      const ExploreScreen(),
      const SavedScreen(),
      const AboutScreen(),
    ];

    return Scaffold(
      key: const ValueKey('main-shell'),
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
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
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash-screen'),
                onFinished: () => setState(() => _showSplash = false),
              )
            : _buildMainShell(),
      ),
    );
  }
}
