import 'package:eda_ai/data/repositories/upload_image_and_check_repository.dart';
import 'package:eda_ai/services/api_services/secure_api/secure_api_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton(() => SecureApiService());
  getIt.registerLazySingleton(() => UploadImageAndCheckRepository());
}
