
 // ignore_for_file: avoid_print
 
 import 'package:dio/dio.dart';
import 'api_constants.dart';
import '../errors/api_error_handler.dart';

class DioHelper {
  final Dio dio;

  DioHelper()
      : dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
            headers: {
              'Accept': 'application/json',
            },
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('REQUEST: ${options.method} ${options.path}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print('RESPONSE: ${response.statusCode}');
          handler.next(response);
        },
        onError: (error, handler) {
          print('ERROR: ${error.message}');
          handler.next(error);
        },
      ),
    );
  }

  Future<Response> getData({
  required String url,
  Map<String, dynamic>? query,
  }) async {
  try {
    return await dio.get(
      url,
      queryParameters: query,
    );
   } on DioException catch (error) {
    throw Exception(ApiErrorHandler.handleError(error));
   }
 }

 Future<Response> postData({
  required String url,
  dynamic data,
 }) async {
  try {
    return await dio.post(
      url,
      data: data,
    );
  } on DioException catch (error) {
    throw Exception(ApiErrorHandler.handleError(error));
  }
}
}