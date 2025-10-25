import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/doc_app.dart';
import '../../presentation/routing/app_router.dart';
import '../../presentation/theme/theme_cubit.dart';
import '../di/service_locator.dart';

class AppRunner {
  static void run() {
    runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeCubit()),
        ],
        child: DocApp(
          appRouter: getIt<AppRouter>(),
        ),
      ),
    );
  }
}
