import 'package:dio/dio.dart';
import 'package:spring_bloc/core/network/logger.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.i("➡️ REQUEST[${options.method}] => PATH: ${options.uri}");
    AppLogger.d("Headers: ${options.headers}");
    AppLogger.d("Data: ${options.data}");
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.i(
        "✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}");
    AppLogger.d("Data: ${response.data}");
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.e(
        "❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}");
    AppLogger.e("Message: ${err.message}");
    super.onError(err, handler);
  }
}
