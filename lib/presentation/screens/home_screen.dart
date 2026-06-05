import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/presentation/screens/events_screen.dart';
import 'package:gse_weather/presentation/screens/favorites_screen.dart';
import 'package:gse_weather/presentation/screens/forecast_screen.dart';
import '../../config/theme/app_theme.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    EventsScreen(),
    ForecastScreen(),
    FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: secondaryColor,
        indicatorColor: accentColor.withValues(alpha: 0.2),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.thunderstorm_outlined, color: textSecondary),
            selectedIcon: Icon(Icons.thunderstorm, color: accentColor),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined, color: textSecondary),
            selectedIcon: Icon(Icons.calendar_month, color: accentColor),
            label: 'Pronóstico',
          ),
          NavigationDestination(
            icon: Icon(Icons.star_outline, color: textSecondary),
            selectedIcon: Icon(Icons.star, color: accentColor),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}