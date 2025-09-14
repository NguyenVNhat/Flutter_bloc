import 'package:spring_bloc/data/models/request/register_request.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterRequest data;

  RegisterSuccess({required this.data});
}

class RegisterError extends RegisterState {
  final String error;

  RegisterError({required this.error});
}
