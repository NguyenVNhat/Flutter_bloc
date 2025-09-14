import 'package:spring_bloc/core/network/api_endpoint.dart';
import 'package:spring_bloc/core/network/dio_client.dart';
import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/data/models/request/verify_otp_request.dart';
import 'package:spring_bloc/data/models/response/api_response.dart';
import 'package:spring_bloc/dependencies.dart';

abstract class AuthService {
  Future<ApiResponse> login(LoginRequest request);
  Future<ApiResponse> registerGoogle(RegisterRequest request);
  Future<ApiResponse> registerEmail(RegisterRequest request);
  Future<ApiResponse> verifyOtp(VerifyOtpRequest request);
}

class AuthServiceImpl implements AuthService {
  final dio = sl<DioClient>();

  @override

  /// Login to the system using email and password.
  ///
  /// [request] is the [LoginRequest] which contains the email and password.
  ///
  /// Returns a [Future] of [ApiResponse] which contains the result of the login attempt.
  /// If the login is successful, the [ApiResponse] will contain a successful response.
  /// If the login fails, the [ApiResponse] will contain an error response with a message describing the error.
  Future<ApiResponse> login(LoginRequest request) async {
    try {
      final response =
          await dio.post(ApiEndpoint.login, data: request.toJson());
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(e.toString());
    }
  }

  @override

  /// Register to the system using google.
  ///
  /// [request] is the [RegisterRequest] which contains the type of account, email and password.
  ///
  /// Returns a [Future] of [ApiResponse] which contains the result of the registration attempt.
  /// If the registration is successful, the [ApiResponse] will contain a successful response.
  /// If the registration fails, the [ApiResponse] will contain an error response with a message describing the error.
  Future<ApiResponse> registerGoogle(RegisterRequest request) async {
    try {
      final response =
          await dio.post(ApiEndpoint.registerGoogle, data: request.toJson());
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(e.toString());
    }
  }

  @override

  /// Register to the system using email and password.
  ///
  /// [request] is the [RegisterRequest] which contains the type of account, email and password.
  ///
  /// Returns a [Future] of [ApiResponse] which contains the result of the registration attempt.
  /// If the registration is successful, the [ApiResponse] will contain a successful response.
  /// If the registration fails, the [ApiResponse] will contain an error response with a message describing the error.
  Future<ApiResponse> registerEmail(RegisterRequest request) async {
    try {
      final response =
          await dio.post(ApiEndpoint.registerEmail, data: request.toJson());
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(e.toString());
    }
  }

  @override
  Future<ApiResponse> verifyOtp(VerifyOtpRequest request) async {
    try {
      final response =
          await dio.post(ApiEndpoint.verifyOtp, data: request.toJson());
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(e.toString());
    }
  }
}
