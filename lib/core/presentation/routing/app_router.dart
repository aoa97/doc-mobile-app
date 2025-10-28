import 'package:flutter/material.dart';

import '../../../app/presentation/screens/not_found_screen.dart';
import '../../../modules/auth/ui/screen/login_screen.dart';
import '../../../modules/auth/ui/screen/register_screen.dart';
import '../../../modules/home/ui/home_screen.dart';
import 'app_routes.dart';
import 'route_builders.dart';

class AppRouter {
  final navigatorKey = GlobalKey<NavigatorState>();

  Route? onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.login => RouteBuilders.animated(LoginScreen()),
      AppRoutes.register => RouteBuilders.animated(const RegisterScreen()),
      AppRoutes.home => RouteBuilders.animated(const HomeScreen()),
      _ => null,
    };
  }

  Route? onUnknownRoute(RouteSettings settings) => RouteBuilders.animated(
    NotFoundScreen(routePath: settings.name),
  );
}
