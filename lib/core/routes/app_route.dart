import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/presentation/dashboard_page/dashboard_screen.dart';
import 'package:spring_bloc/presentation/home_page/home_screen.dart';
import 'package:spring_bloc/presentation/login_page/login_bloc/login_cubit.dart';
import 'package:spring_bloc/presentation/login_page/login_screen.dart';
import 'package:spring_bloc/presentation/register_page/register_bloc/register_cubit.dart';
import 'package:spring_bloc/presentation/register_page/register_screen.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_bloc/verify_otp_cubit.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_screen.dart';

class AppRoute {
  static final String login = '/login';
  static final String register = '/register';
  static final String otp = '/otp';
  static final String home = '/home';
  static final String dashboard = '/dashboard';
}

final GoRouter router = GoRouter(
  initialLocation: AppRoute.login,
  routes: [
    GoRoute(
      path: AppRoute.login,
      builder: (context, state) => BlocProvider(
        create: (_) => LoginCubit(),
        child: LoginScreen(),
      ),
    ),
    GoRoute(
      path: AppRoute.register,
      builder: (context, state) => BlocProvider(
        create: (_) => RegisterCubit(),
        child: RegisterScreen(),
      ),
    ),
    GoRoute(
      path: AppRoute.otp,
      builder: (context, state) => BlocProvider(
        create: (_) => VerifyOtpCubit(),
        child: VerifyOtpScreen(
          request: state.extra as RegisterRequest,
        ),
      ),
    ),
    GoRoute(
      path: AppRoute.login,
      builder: (context, state) => BlocProvider(
        create: (_) => LoginCubit(),
        child: LoginScreen(),
      ),
    ),
    GoRoute(
      path: AppRoute.dashboard,
      builder: (context, state) => BlocProvider(
        create: (_) => LoginCubit(),
        child: DashboardScreen(),
      ),
    ),
    GoRoute(
      path: AppRoute.home,
      builder: (context, state) => BlocProvider(
        create: (_) => LoginCubit(),
        child: HomeScreen(),
      ),
    ),
  ],
);
