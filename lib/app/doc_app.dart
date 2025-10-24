import 'package:flutter/material.dart';

import '../core/routing/app_router.dart';
import '../core/routing/app_routes.dart';

class DocApp extends StatelessWidget {
  final AppRouter appRouter;

  const DocApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: appRouter.navigatorKey,
      onGenerateRoute: appRouter.onGenerateRoute,
      onUnknownRoute: appRouter.onUnknownRoute,
      initialRoute: AppRoutes.login,
    );
  }
}
