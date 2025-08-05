import 'dart:io';

import 'package:eda_ai/models/app_response.dart';
import 'package:eda_ai/services/api_services/secure_api/secure_api_service.dart';
import 'package:eda_ai/services/get_it/get_it.dart';

class UploadImageAndCheckRepository {
  Future<AppResponse> uploadImageAndCheck({
    required File imageFile,
    required String comment,
  }) async {
    return await getIt.get<SecureApiService>().uploadImageAndCheck(
      imageFile: imageFile,
      comment: comment,
    );
  }
}
