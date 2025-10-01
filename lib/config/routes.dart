import 'package:weather_app/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/presentation/screens/details_screen.dart';
import 'package:weather_app/presentation/screens/search_screen.dart';
import 'package:weather_app/presentation/screens/settings_screen.dart';
import 'package:weather_app/presentation/screens/favorites_screen.dart';

class Routes {
  static const String home = '/';
  static const String search = '/search';
  static const String details = '/details';
  static const String settings = '/settings';
  static const String favorites = '/favorites';
}




class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.search:
        return MaterialPageRoute(builder: (_) => SearchScreen());
      case Routes.details:
        return MaterialPageRoute(builder: (_) => DetailsScreen());
      case Routes.settings:
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case Routes.favorites:
        return MaterialPageRoute(builder: (_) => FavoritesScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
