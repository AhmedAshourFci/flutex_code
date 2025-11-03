 import 'package:flutex_admin/core/service/api_service.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
 import 'firebase_notifications/logic/firebase_cubit.dart';
import 'firebase_notifications/logic/firebase_repo.dart';



final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  getIt.registerLazySingleton<ApiClient>(() =>
      ApiClient(sharedPreferences: Get.find()));
  getIt.registerLazySingleton<FirebaseRepo>(() => FirebaseRepo(getIt()));
  getIt.registerFactory<FirebaseCubit>(() => FirebaseCubit(getIt()));
}