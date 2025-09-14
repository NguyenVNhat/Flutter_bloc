import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/data/models/request/verify_otp_request.dart';
import 'package:spring_bloc/data/models/response/api_response.dart';

abstract class AuthRepository {
  Future<ApiResponse> login(LoginRequest request);
  Future<ApiResponse> registerGoogle(RegisterRequest request);
  Future<ApiResponse> loginByGoogle();
  Future<ApiResponse> registerEmail(RegisterRequest request);
  Future<ApiResponse> verifyOtp(VerifyOtpRequest request);
}
