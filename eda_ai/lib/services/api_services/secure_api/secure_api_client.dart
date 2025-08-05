import 'package:dio/dio.dart';
import 'package:eda_ai/services/api_services/custom_exceptions.dart';
import 'package:eda_ai/utils/constants.dart';

class SecureApiClient {
  SecureApiClient() {
    _init();
  }

  late Dio dio;

  _init() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(milliseconds: 35000),
        receiveTimeout: const Duration(milliseconds: 33000),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onError: ((error, handler) {
          switch (error.type) {
            case DioExceptionType.connectionTimeout:
            case DioExceptionType.sendTimeout:
              throw DeadlineExceededException(error.requestOptions);
            case DioExceptionType.receiveTimeout:
              throw ReceiveTimeOutException(error.requestOptions);
            case DioExceptionType.badResponse:
            case DioExceptionType.cancel:
              throw CancelException(error.requestOptions);
            case DioExceptionType.badCertificate:
              throw BadCertificateException(error.requestOptions);
            case DioExceptionType.connectionError:
              throw NoInternetConnectionException(error.requestOptions);
            case DioExceptionType.unknown:
              throw UnknownException(error.requestOptions);
          }
        }),
        onRequest: (requestOptions, handler) {
          requestOptions.headers["Authorization"] = "Bearer $token";
          requestOptions.headers["accept"] = "application/json";
          return handler.next(requestOptions);
        },
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          return handler.next(response);
        },
      ),
    );
  }
}
