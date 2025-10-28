import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/doc_app.dart';
import 'core/infrastructure/config/app_initializer.dart';
import 'core/infrastructure/di/service_locator.dart';
import 'core/presentation/routing/app_router.dart';
import 'core/presentation/theme/theme_cubit.dart';
import 'modules/auth/controller/cubit/auth_cubit.dart';

void main() async {
  await AppInitializer.setup();

  // await sl<SecureStorageFacade>().deleteAll();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ThemeCubit>()),
        BlocProvider(create: (_) => sl<AuthCubit>()..onAppStart()),
      ],
      child: DocApp(
        appRouter: sl<AppRouter>(),
      ),
    ),
  );
}
