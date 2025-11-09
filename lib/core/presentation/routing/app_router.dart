import 'package:flutter/material.dart';

import '../../../app/presentation/layouts/authenticated_shell.dart';
import '../../../app/presentation/screens/not_found_screen.dart';
import '../../../modules/auth/ui/screen/login_screen.dart';
import '../../../modules/auth/ui/screen/register_screen.dart';
import 'app_routes.dart';
import 'route_builders.dart';

class AppRouter {
  final navigatorKey = GlobalKey<NavigatorState>();

  Route? onGenerateRoute(RouteSettings settings) {
    return switch (settings.name) {
      AppRoutes.login => RouteBuilders.animated(LoginScreen(), settings: settings),
      AppRoutes.register => RouteBuilders.animated(const RegisterScreen(), settings: settings),
      AppRoutes.home => RouteBuilders.animated(const AuthenticatedShell(), settings: settings),
      _ => null,
    };
  }

  Route? onUnknownRoute(RouteSettings settings) => RouteBuilders.animated(
    NotFoundScreen(routePath: settings.name),
  );
}
