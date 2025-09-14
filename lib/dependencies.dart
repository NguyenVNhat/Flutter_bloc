import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spring_bloc/core/network/dio_client.dart';
import 'package:spring_bloc/core/services/auth_service.dart';
import 'package:spring_bloc/data/repository/auth_repository_impl.dart';
import 'package:spring_bloc/domain/repository/auth_repository.dart';
import 'package:spring_bloc/domain/usecases/login_google_usecase.dart';
import 'package:spring_bloc/domain/usecases/login_usecase.dart';
import 'package:spring_bloc/domain/usecases/register_email_usecase.dart';
import 'package:spring_bloc/domain/usecases/register_google_usecase.dart';
import 'package:spring_bloc/domain/usecases/verify_otp_usecase.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<SharedPreferences>(
      await SharedPreferences.getInstance());

  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<AuthService>(() => AuthServiceImpl());
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
  sl.registerLazySingleton<LoginUsecase>(() => LoginUsecase());
  sl.registerLazySingleton<LoginGoogleUsecase>(() => LoginGoogleUsecase());
  sl.registerLazySingleton<RegisterGoogleUsecase>(
      () => RegisterGoogleUsecase());
  sl.registerLazySingleton<RegisterEmailUsecase>(() => RegisterEmailUsecase());
  sl.registerLazySingleton<VerifyOtpUsecase>(() => VerifyOtpUsecase());
}
