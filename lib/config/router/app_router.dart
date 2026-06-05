
import 'package:go_router/go_router.dart';
import 'package:gse_weather/presentation/screens/forecast_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/events_screen.dart';
import '../../presentation/screens/favorites_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/forecast',
      builder: (context, state) => const ForecastScreen(),
    ),
    GoRoute(
      path: '/events',
      builder: (context, state) => const EventsScreen(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
  ],
);