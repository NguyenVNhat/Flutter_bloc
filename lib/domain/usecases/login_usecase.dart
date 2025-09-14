import 'package:spring_bloc/core/usecases/usecases.dart';
import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/data/models/response/login_response.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/repository/auth_repository.dart';

class LoginUsecase extends UseCase<LoginResponse, LoginRequest> {
  @override
  Future<void> call({
    params,
    required Function(LoginResponse data) onSuccess,
    required Function(dynamic) onError,
  }) async {
    final result = await sl<AuthRepository>().login(params as LoginRequest);
    final code = result.response?.statusCode ?? 400;
    if (code >= 200 && code < 300) {
      final data = result.response?.data as Map<String, dynamic>;
      if (data['code'] != 200) {
        onError(data['message']);
      } else {
        onSuccess(LoginResponse.fromJson(data['data']));
      }
    } else {
      onError(result.error);
    }
  }
}
