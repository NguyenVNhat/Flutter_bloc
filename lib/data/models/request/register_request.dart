class RegisterRequest {
  final String typeAccount;
  final String email;
  final String password;

  RegisterRequest({
    required this.typeAccount,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'typeAccount': typeAccount,
      'email': email,
      'password': password,
    };
  }
}
