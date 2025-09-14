class ApiEndpoint {
  static const String domain = 'http://192.168.1.38';
  static const String port = "8080";

  static const String baseUrl = '$domain:$port';

  static const String login = '/auth/login';
  static const String registerGoogle = '/auth/register-google';
  static const String registerEmail = '/auth/register-email';
  static const String verifyOtp = '/auth/verify-otp';
}
