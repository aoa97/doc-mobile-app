import 'package:flutter/material.dart';

import '../../app/presentation/screens/not_found_screen.dart';
import '../../modules/auth/ui/auth_screen.dart';
import '../../modules/home/ui/home_screen.dart';
import 'app_routes.dart';

class AppRouter {
  final navigatorKey = GlobalKey<NavigatorState>();

  Route? onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.home => MaterialPageRoute(builder: (_) => const HomeScreen()),
      AppRoutes.login => MaterialPageRoute(builder: (_) => const AuthScreen()),
      _ => null,
    };
  }

  Route? onUnknownRoute(RouteSettings settings) => MaterialPageRoute(
    builder: (_) => NotFoundScreen(routePath: settings.name),
  );
}
