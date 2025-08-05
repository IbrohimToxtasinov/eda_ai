import 'dart:io';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:eda_ai/models/app_response.dart';
import 'package:eda_ai/services/api_services/secure_api/secure_api_client.dart';

class SecureApiService extends SecureApiClient {
  Future<AppResponse> uploadImageAndCheck({
    required File imageFile,
    required String comment,
  }) async {
    AppResponse appResponse = AppResponse();

    try {
      final String fileName = imageFile.path.split('/').last;

      final String formattedDate = DateFormat(
        'yyyy-MM-dd HH:mm:ss',
      ).format(DateTime.now());

      FormData formData = FormData.fromMap({
        "locale": "en",
        "image": await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
        "created_at": formattedDate,
        "comment": comment,
      });

      final Response response = await dio.post(
        '/api/analyze-image/',
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer 35fa40e8-14ec-414f-b0c2-f893b926e2a6",
          },
        ),
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        appResponse.data = response.data;
      }
    } catch (error) {
      appResponse.errorMessage = error.toString();
    }

    return appResponse;
  }
}
