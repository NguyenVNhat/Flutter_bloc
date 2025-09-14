import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spring_bloc/core/config/app_preferences.dart';
import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/usecases/login_google_usecase.dart';
import 'package:spring_bloc/domain/usecases/login_usecase.dart';
import 'package:spring_bloc/presentation/login_page/login_bloc/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> login({required LoginRequest request}) async {
    emit(LoginLoading());
    try {
      await sl<LoginUsecase>().call(
          params: request,
          onSuccess: (data) {
            sl<SharedPreferences>()
                .setString(AppPreferences.accessToken, data.accessToken);
            emit(LoginSuccess(data: data));
          },
          onError: (error) {
            emit(LoginError(error: error));
          });
    } catch (e) {
      emit(LoginError(error: e.toString()));
    }
  }

  Future<void> loginGoogle() async {
    emit(LoginLoading());
    try {
      await sl<LoginGoogleUsecase>().call(
          params: null,
          onSuccess: (data) {
            sl<SharedPreferences>()
                .setString(AppPreferences.accessToken, data.accessToken);
            emit(LoginSuccess(data: data));
          },
          onError: (error) {
            emit(LoginError(error: error));
          });
    } catch (e) {
      emit(LoginError(error: e.toString()));
    }
  }
}
