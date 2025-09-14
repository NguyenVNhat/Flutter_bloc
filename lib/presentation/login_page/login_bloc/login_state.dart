import 'package:spring_bloc/data/models/response/login_response.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponse data;

  LoginSuccess({required this.data});
}

class LoginError extends LoginState {
  final String error;

  LoginError({required this.error});
}
