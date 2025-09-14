import 'package:dio/dio.dart';
import 'package:spring_bloc/core/network/api_endpoint.dart';
import 'package:spring_bloc/core/network/logging_interceptor.dart';

class DioClient {
  final Dio _dio;
  DioClient()
      : _dio = Dio(BaseOptions(
          baseUrl: ApiEndpoint.baseUrl,
          connectTimeout: Duration(seconds: 5),
          receiveTimeout: Duration(seconds: 5),
        )) {
    _dio.interceptors.add(LoggingInterceptor());
  }
  Dio get dio => _dio;

  /// GET
  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// POST
  Future<Response> post(String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.post(ApiEndpoint.baseUrl + path,
          data: data, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// PUT
  Future<Response> put(String path, {dynamic data}) async {
    try {
      final response = await _dio.put(path, data: data);
      return response;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// DELETE
  Future<Response> delete(String path, {dynamic data}) async {
    try {
      final response = await _dio.delete(path, data: data);
      return response;
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// Xử lý lỗi
  String _handleError(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout) {
      return "Connection Timeout";
    } else if (error.type == DioExceptionType.receiveTimeout) {
      return "Receive Timeout";
    } else if (error.type == DioExceptionType.badResponse) {
      return "Server error: ${error.response?.statusCode}";
    } else {
      return error.message ?? "Unexpected error";
    }
  }
}
