import 'package:spring_bloc/data/models/request/register_request.dart';

class VerifyOtpRequest {
  RegisterRequest request;
  String otp;
  VerifyOtpRequest({
    required this.request,
    required this.otp,
  });
  Map<String, dynamic> toJson() {
    return {
      'registerRequest': request.toJson(),
      'otp': otp,
    };
  }
}
