import 'package:get_it/get_it.dart';
import 'core/network/dio_helper.dart';
import 'features/authentication/data/datasources/auth_remote_data_source.dart';
import 'features/authentication/data/repositories/auth_repository.dart';
import 'features/authentication/presentation/viewmodels/register_cubit.dart';
final getIt = GetIt.instance;

 void setupDependencies() {
  getIt.registerLazySingleton<DioHelper>(
    () => DioHelper(),
  );

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<DioHelper>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerFactory<RegisterCubit>(
  () => RegisterCubit(getIt<AuthRepository>()),
);
}