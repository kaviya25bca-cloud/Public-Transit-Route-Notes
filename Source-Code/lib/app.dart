import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class PublicTransitRouteNotesApp extends StatefulWidget {
  const PublicTransitRouteNotesApp({super.key});

  @override
  State<PublicTransitRouteNotesApp> createState() =>
      _PublicTransitRouteNotesAppState();
}

class _PublicTransitRouteNotesAppState
    extends State<PublicTransitRouteNotesApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      const DashboardScreen(),
      const FavoritesScreen(),
      SettingsScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
      ),
    ];

    return MaterialApp(
      title: 'Public Transit Route Notes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favorites'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}
