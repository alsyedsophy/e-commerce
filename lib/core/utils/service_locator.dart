import 'package:e_commerce/core/networking/dio_helper.dart';
import 'package:e_commerce/core/utils/storage_helper.dart';
import 'package:e_commerce/features/auth/repo/auth_repo.dart';
import 'package:e_commerce/features/cart/repo/cart_repo.dart';
import 'package:e_commerce/features/home_screen/repo/home_repo.dart';
import 'package:get_it/get_it.dart';

GetIt sl = GetIt.instance;

void setupServiceLocator() {
  DioHelper dio = DioHelper();

  // dio helper
  sl.registerSingleton<DioHelper>(dio);

  // Auth
  sl.registerLazySingleton(() => AuthRepo(sl<DioHelper>()));
  // home repo
  sl.registerLazySingleton(() => HomeRepo(sl<DioHelper>()));

  // Cart Repo
  sl.registerLazySingleton(() => CartRepo(sl<DioHelper>()));

  // storage helper
  sl.registerLazySingleton(() => StorageHelper());
}
