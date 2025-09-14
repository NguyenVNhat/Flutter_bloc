import 'package:spring_bloc/data/models/response/login_response.dart';

abstract class VerifyOtpState {}

class VerifyOtpInitial extends VerifyOtpState {}

class VerifyOtpLoading extends VerifyOtpState {}

class ResendOtpLoading extends VerifyOtpState {}

class ResendOtpSuccess extends VerifyOtpState {}

class VerifyOtpSuccess extends VerifyOtpState {
  final LoginResponse data;
  VerifyOtpSuccess({required this.data});
}

class VerifyOtpError extends VerifyOtpState {
  final String error;
  VerifyOtpError({required this.error});
}
