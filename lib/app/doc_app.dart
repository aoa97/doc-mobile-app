import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/presentation/routing/app_router.dart';
import '../core/presentation/routing/app_routes.dart';
import '../core/presentation/theme/theme_cubit.dart';

class DocApp extends StatelessWidget {
  final AppRouter appRouter;

  const DocApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    final currentTheme = context.watch<ThemeCubit>().state;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: appRouter.navigatorKey,
      onGenerateRoute: appRouter.onGenerateRoute,
      onUnknownRoute: appRouter.onUnknownRoute,
      initialRoute: AppRoutes.login,
      theme: currentTheme,
      builder: (context, child) => Scaffold(
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          child: const Icon(Icons.brightness_6),
          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
        ),
        body: child,
      ),
    );
  }
}
