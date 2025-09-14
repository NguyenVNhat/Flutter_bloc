import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_bloc/common/widgets/button_common.dart';
import 'package:spring_bloc/common/widgets/input_common.dart';
import 'package:spring_bloc/common/widgets/input_password.dart';
import 'package:spring_bloc/core/config/app_color.dart';
import 'package:spring_bloc/core/config/app_images.dart';
import 'package:spring_bloc/core/config/app_size.dart';
import 'package:spring_bloc/core/config/text_style.dart';
import 'package:spring_bloc/core/routes/app_route.dart';
import 'package:spring_bloc/data/models/request/login_request.dart';
import 'package:spring_bloc/presentation/login_page/login_bloc/login_cubit.dart';
import 'package:spring_bloc/presentation/login_page/login_bloc/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool hidePassword = true;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              context.go(AppRoute.dashboard);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: appWidth(context),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 24,
                        children: [
                          Text(
                            "Welcome!",
                            style: H1,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8,
                            children: [
                              InputCommon(
                                controller: emailController,
                                hintText: "Email Address",
                                keyboardType: TextInputType.emailAddress,
                              ),
                              InputPassword(
                                controller: passwordController,
                                hintText: "Password",
                                obscureText: hidePassword,
                                onTapSuffixIcon: () {
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Text(
                                  "Forgot password?",
                                  style: ACTIONM.copyWith(
                                    color: AppColor.highLightDarkest,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (state is LoginError)
                            Text(
                              state.error,
                              style: BODYM.copyWith(color: AppColor.errorDark),
                            ),
                          ButtonCommon(
                            text: "Login",
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<LoginCubit>().login(
                                      request: LoginRequest(
                                        email: emailController.text,
                                        password: passwordController.text,
                                      ),
                                    );
                              }
                            },
                          ),
                          Center(
                            child: RichText(
                              text: TextSpan(
                                text: "Not a member? ",
                                style: BODYM.copyWith(
                                  color: AppColor.neuralDarkLightest,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Register now",
                                    style: ACTIONM.copyWith(
                                      color: AppColor.highLightDarkest,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        context.push(AppRoute.register);
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: appWidth(context),
                            height: 1,
                            color: AppColor.neuralLightDark,
                          ),
                          Center(
                            child: Text(
                              "Or continue with",
                              style: BODYM.copyWith(
                                color: AppColor.neuralDarkLightest,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 12,
                            children: [
                              anotherMethodLogin(
                                context,
                                icon: AppImages.iconLogoGoogle,
                                onTap: () {
                                  context.read<LoginCubit>().loginGoogle();
                                },
                                color: AppColor.errorDark,
                              ),
                              anotherMethodLogin(
                                context,
                                icon: AppImages.iconLogoApple,
                                onTap: () {},
                                color: AppColor.neuralLightDarkest,
                              ),
                              anotherMethodLogin(
                                context,
                                icon: AppImages.iconLogoFacebook,
                                onTap: () {},
                                color: AppColor.highLightDarkest,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: appWidth(context),
                    constraints: BoxConstraints(
                      maxHeight: appWidth(context) * 0.832,
                    ),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImages.defaultImageBg),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget anotherMethodLogin(BuildContext context,
      {required String icon,
      required VoidCallback onTap,
      required Color color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        child: IconButton(
          onPressed: onTap,
          icon: SvgPicture.asset(
            icon,
            width: 12,
            height: 12,
          ),
        ),
      ),
    );
  }
}
