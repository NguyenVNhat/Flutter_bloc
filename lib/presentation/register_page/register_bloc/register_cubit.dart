import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spring_bloc/core/config/enum.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/usecases/register_email_usecase.dart';
import 'package:spring_bloc/presentation/register_page/register_bloc/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  Future<void> register(
      {required String email, required String password}) async {
    emit(RegisterLoading());
    try {
      final request = RegisterRequest(
          typeAccount: LoginMeThods.email.name,
          email: email,
          password: password);
      await sl<RegisterEmailUsecase>().call(
        params: request,
        onSuccess: (data) {
          emit(
            RegisterSuccess(data: request),
          );
        },
        onError: (error) {
          emit(RegisterError(error: error.toString()));
        },
      );
    } catch (e) {
      emit(RegisterError(error: e.toString()));
    }
  }
}
