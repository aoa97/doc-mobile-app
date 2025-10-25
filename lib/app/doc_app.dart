import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/presentation/routing/app_router.dart';
import '../core/presentation/routing/app_routes.dart';
import '../core/presentation/theme/theme_cubit.dart';
import '../core/presentation/widgets/app_scaffold_wrapper.dart';

class DocApp extends StatelessWidget {
  final AppRouter appRouter;

  const DocApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    final currentTheme = context.watch<ThemeCubit>().state;

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: appRouter.navigatorKey,
        onGenerateRoute: appRouter.onGenerateRoute,
        onUnknownRoute: appRouter.onUnknownRoute,
        initialRoute: AppRoutes.login,
        theme: currentTheme,
        builder: (context, child) => AppScaffoldWrapper(
          child: child,
        ),
      ),
    );
  }
}
