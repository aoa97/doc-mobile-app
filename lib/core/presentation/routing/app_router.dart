import 'package:flutter/material.dart';

import '../../../app/presentation/screens/not_found_screen.dart';
import '../../../modules/auth/modules/login/ui/login_screen.dart';
import '../../../modules/auth/modules/register/ui/register_screen.dart';
import '../../../modules/home/ui/home_screen.dart';
import 'app_routes.dart';
import 'route_builders.dart';

class AppRouter {
  final navigatorKey = GlobalKey<NavigatorState>();

  Route? onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.home => RouteBuilders.animated(const HomeScreen()),
      AppRoutes.login => RouteBuilders.animated(const LoginScreen()),
      AppRoutes.register => RouteBuilders.animated(const RegisterScreen()),
      _ => null,
    };
  }

  Route? onUnknownRoute(RouteSettings settings) => RouteBuilders.animated(
    NotFoundScreen(routePath: settings.name),
  );
}
