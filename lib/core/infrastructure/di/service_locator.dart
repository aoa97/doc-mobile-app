import 'package:get_it/get_it.dart';

import '../../presentation/routing/app_router.dart';
import '../../presentation/theme/theme_cubit.dart';

final getIt = GetIt.instance;

Future setupServiceLocator() async {
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
