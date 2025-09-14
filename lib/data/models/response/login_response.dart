class LoginResponse {
  final String accessToken;
  final String email;

  LoginResponse(this.accessToken, this.email);

  LoginResponse.fromJson(Map<String, dynamic> json)
      : accessToken = json['accessToken'],
        email = json['email'];
}
