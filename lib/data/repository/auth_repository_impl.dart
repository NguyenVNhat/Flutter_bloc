import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:spring_bloc/core/config/enum.dart';
import 'package:spring_bloc/core/network/logger.dart';
import 'package:spring_bloc/core/services/auth_service.dart';
import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/data/models/request/verify_otp_request.dart';
import 'package:spring_bloc/data/models/response/api_response.dart';
import 'package:spring_bloc/dependencies.dart';
import 'package:spring_bloc/domain/repository/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override

  /// Login to the system using email and password.
  ///
  /// [request] is a [LoginRequest] object containing the email and password.
  ///
  /// Returns a [Future] containing a [ApiResponse] object.
  ///
  /// If the login is successful, the [ApiResponse] object will contain a [LoginResponse] object.
  /// If the login fails, the [ApiResponse] object will contain an error message.
  Future<ApiResponse> login(LoginRequest request) {
    return sl<AuthService>().login(request);
  }

  @override

  /// Register to the system using google account.
  ///
  /// [request] is a [RegisterRequest] object containing the email and password.
  ///
  /// Returns a [Future] containing a [ApiResponse] object.
  ///
  /// If the registration is successful, the [ApiResponse] object will contain a [LoginResponse] object.
  /// If the registration fails, the [ApiResponse] object will contain an error message.
  Future<ApiResponse> registerGoogle(RegisterRequest request) async {
    return await sl<AuthService>().registerGoogle(request);
  }

  @override

  /// Login to the system using google account.
  ///
  /// This method will prompt the user to sign in with their google account.
  /// If the sign in is successful, it will create a new user in the system
  /// using the google account data.
  ///
  /// Returns a [Future] containing a [ApiResponse] object.
  ///
  /// If the login is successful, the [ApiResponse] object will contain a [LoginResponse] object.
  /// If the login fails, the [ApiResponse] object will contain an error message.
  Future<ApiResponse> loginByGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return ApiResponse();

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      ApiResponse data = ApiResponse();
      final userCredential = await _auth.signInWithCredential(credential);
      if (userCredential.user != null) {
        data = await registerGoogle(RegisterRequest(
          typeAccount: LoginMeThods.google.name,
          email: userCredential.user?.email ?? "",
          password: userCredential.user?.uid ?? "",
        ));
      }
      if (data.response != null) {
        return data;
      } else {
        return ApiResponse();
      }
    } catch (e) {
      AppLogger.e("Error: $e");
      return ApiResponse();
    }
  }

  @override

  /// Register to the system using email and password.
  ///
  /// [request] is a [RegisterRequest] object containing the email and password.
  ///
  /// Returns a [Future] containing a [ApiResponse] object.
  ///
  /// If the registration is successful, the [ApiResponse] object will contain a [LoginResponse] object.
  /// If the registration fails, the [ApiResponse] object will contain an error message.
  Future<ApiResponse> registerEmail(RegisterRequest request) async {
    return await sl<AuthService>().registerEmail(request);
  }

  @override

  /// Verify an OTP code using the provided request.
  ///
  /// [request] is a [VerifyOtpRequest] object containing the OTP code.
  ///
  /// Returns a [Future] containing a [ApiResponse] object.
  ///
  /// If the verification is successful, the [ApiResponse] object will contain a successful response.
  /// If the verification fails, the [ApiResponse] object will contain an error message.
  Future<ApiResponse> verifyOtp(VerifyOtpRequest request) {
    return sl<AuthService>().verifyOtp(request);
  }
}
