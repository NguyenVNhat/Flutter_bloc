import 'package:spring_bloc/core/usecases/usecases.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/repository/auth_repository.dart';

class RegisterEmailUsecase implements UseCase<String, RegisterRequest> {
  @override
  Future<void> call({
    RegisterRequest? params,
    required Function(String data) onSuccess,
    required Function(dynamic p1) onError,
  }) async {
    try {
      final result =
          await sl<AuthRepository>().registerEmail(params as RegisterRequest);
      final code = result.response?.statusCode ?? 400;
      if (code >= 200 && code < 300) {
        final data = result.response?.data as Map<String, dynamic>;
        if (data['code'] != 200) {
          onError(data['message']);
        } else {
          onSuccess(data['message']);
        }
      } else {
        onError(result.error);
      }
    } catch (e) {
      onError(e);
    }
  }
}
