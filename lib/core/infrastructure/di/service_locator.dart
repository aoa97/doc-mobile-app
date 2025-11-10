import 'package:get_it/get_it.dart';

import '../../../modules/auth/controller/cubit/auth_cubit.dart';
import '../../../modules/auth/data/data_sources/auth_local_data_source.dart';
import '../../../modules/auth/data/data_sources/auth_remote_data_source.dart';
import '../../../modules/auth/data/repository/auth_repository.dart';
import '../../presentation/routing/app_router.dart';
import '../../presentation/theme/theme_cubit.dart';
import '../config/app_config.dart';
import '../local/secure_storage_facade.dart';
import '../local/shared_prefs_facade.dart';
import '../network/api_client.dart';
import '../network/dio_facade.dart';

final sl = GetIt.instance;

Future setupServiceLocator() async {
  // Global
  sl.registerLazySingleton(() => AppRouter());
  sl.registerLazySingleton(() => ThemeCubit());
  sl.registerLazySingleton(SecureStorageFacade.create);
  sl.registerLazySingleton(DioFacade.create);
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<DioFacade>().dio, baseUrl: AppConfig.apiBaseUrl));
  sl
    ..registerLazySingletonAsync(() async => await SharedPrefsFacade.create())
    ..isReady<SharedPrefsFacade>();

  // Auth
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl()));
  sl.registerLazySingleton(() => AuthLocalDataSource(sharedPrefsFacade: sl(), secureStorageFacade: sl()));
  sl.registerLazySingleton(() => AuthRepository(remoteDataSource: sl(), localDataSource: sl()));
  sl.registerFactory(() => AuthCubit(authRepo: sl()));
}
