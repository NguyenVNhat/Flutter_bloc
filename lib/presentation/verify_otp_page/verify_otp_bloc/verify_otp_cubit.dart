import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/data/models/request/verify_otp_request.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/usecases/register_email_usecase.dart';
import 'package:spring_bloc/domain/usecases/verify_otp_usecase.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_bloc/verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit() : super(VerifyOtpInitial());

  void resetState() {
    emit(VerifyOtpInitial());
  }

  Future<void> verifyOtp({
    required RegisterRequest request,
    required String otp,
  }) async {
    emit(VerifyOtpLoading());
    try {
      await sl<VerifyOtpUsecase>().call(
        params: VerifyOtpRequest(request: request, otp: otp),
        onSuccess: (data) {
          emit(VerifyOtpSuccess(data: data));
        },
        onError: (error) {
          emit(VerifyOtpError(error: error));
        },
      );
    } catch (e) {
      emit(VerifyOtpError(error: e.toString()));
    }
  }

  Future<void> resendOtp({required RegisterRequest request}) async {
    emit(ResendOtpLoading());
    try {
      await sl<RegisterEmailUsecase>().call(
        params: request,
        onSuccess: (data) {
          emit(ResendOtpSuccess());
        },
        onError: (error) {
          emit(ResendOtpSuccess());
        },
      );
    } catch (e) {
      emit(ResendOtpSuccess());
    }
  }
}
