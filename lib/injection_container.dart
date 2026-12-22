import 'package:get_it/get_it.dart';
import 'core/network/dio_helper.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<DioHelper>(
    () => DioHelper(),
  );
}