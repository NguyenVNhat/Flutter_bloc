import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:spring_bloc/common/widgets/button_common.dart';
import 'package:spring_bloc/common/widgets/checkbox_common.dart';
import 'package:spring_bloc/common/widgets/input_common.dart';
import 'package:spring_bloc/common/widgets/input_password.dart';
import 'package:spring_bloc/core/config/app_color.dart';
import 'package:spring_bloc/core/config/app_size.dart';
import 'package:spring_bloc/core/config/text_style.dart';
import 'package:spring_bloc/core/routes/app_route.dart';
import 'package:spring_bloc/presentation/register_page/register_bloc/register_cubit.dart';
import 'package:spring_bloc/presentation/register_page/register_bloc/register_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
  });
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool agreeTerm = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is RegisterLoading) {
              EasyLoading.show(status: 'Loading...');
            } else if (state is RegisterError) {
              EasyLoading.dismiss();
            } else if (state is RegisterSuccess) {
              context.push(AppRoute.otp, extra: state.data);
              EasyLoading.dismiss();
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
                          Column(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sign up",
                                style: H1,
                              ),
                              Text(
                                "Create an account to get started ",
                                style: BODYS.copyWith(
                                    color: AppColor.neuralDarkLight),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 16,
                            children: [
                              InputCommon(
                                labelText: "Email Address",
                                controller: emailController,
                                hintText: "name@email.com",
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  } else if (!RegExp(
                                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                      .hasMatch(value)) {
                                    return 'Please enter a valid email address';
                                  }
                                  return null;
                                },
                              ),
                              InputPassword(
                                labelText: "Password",
                                controller: passwordController,
                                hintText: "Create a passaword",
                                obscureText: hidePassword,
                                onTapSuffixIcon: () {
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your password';
                                  } else if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                              InputPassword(
                                controller: confirmPasswordController,
                                hintText: "Confirm password",
                                obscureText: hideConfirmPassword,
                                onTapSuffixIcon: () {
                                  setState(() {
                                    hideConfirmPassword = !hideConfirmPassword;
                                  });
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please confirm your password';
                                  } else if (value != passwordController.text) {
                                    return 'Passwords do not match';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                          if (state is RegisterError)
                            Text(
                              state.error,
                              style: BODYM.copyWith(color: AppColor.errorDark),
                            ),
                          SizedBox(
                            width: appWidth(context),
                            child: Row(
                              spacing: 12,
                              children: [
                                CheckboxCommon(
                                  value: agreeTerm,
                                  onChanged: () {
                                    setState(() {
                                      agreeTerm = !agreeTerm;
                                    });
                                  },
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text: "I've read and agree with the ",
                                      style: BODYS.copyWith(
                                          color: AppColor.neuralDarkLight),
                                      children: [
                                        TextSpan(
                                          text: "Terms and Conditions ",
                                          style: ACTIONM.copyWith(
                                            color: AppColor.highLightDarkest,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "and the ",
                                          style: BODYS.copyWith(
                                              color: AppColor.neuralDarkLight),
                                        ),
                                        TextSpan(
                                          text: "Privacy Policy",
                                          style: ACTIONM.copyWith(
                                            color: AppColor.highLightDarkest,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          ButtonCommon(
                            text: "Continue",
                            onPressed: () {
                              if (state is RegisterLoading) return;
                              if (formKey.currentState!.validate() &&
                                  agreeTerm) {
                                context.read<RegisterCubit>().register(
                                      email: emailController.text.trim(),
                                      password: passwordController.text.trim(),
                                    );
                              }
                            },
                          ),
                        ],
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
}
