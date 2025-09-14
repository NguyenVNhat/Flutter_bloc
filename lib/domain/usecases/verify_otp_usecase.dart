import 'package:spring_bloc/core/usecases/usecases.dart';
import 'package:spring_bloc/data/models/request/verify_otp_request.dart';
import 'package:spring_bloc/data/models/response/login_response.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/repository/auth_repository.dart';

class VerifyOtpUsecase extends UseCase<LoginResponse, VerifyOtpRequest> {
  @override
  Future<void> call({
    required Function(dynamic p1) onError,
    required Function(LoginResponse data) onSuccess,
    VerifyOtpRequest? params,
  }) async {
    try {
      final result =
          await sl<AuthRepository>().verifyOtp(params as VerifyOtpRequest);
      final code = result.response?.statusCode ?? 400;
      if (code >= 200 && code < 300) {
        final data = result.response?.data as Map<String, dynamic>;
        if (data['code'] != 200) {
          onError(data['message']);
        } else {
          final loginResponse = LoginResponse.fromJson(data['data']);
          onSuccess(loginResponse);
        }
      } else {
        onError(result.error);
      }
    } catch (e) {
      onError(e);
    }
  }
}
