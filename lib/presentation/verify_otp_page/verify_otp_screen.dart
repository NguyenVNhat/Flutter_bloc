import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:spring_bloc/common/widgets/button_common.dart';
import 'package:spring_bloc/core/config/app_color.dart';
import 'package:spring_bloc/core/config/app_size.dart';
import 'package:spring_bloc/core/config/text_style.dart';
import 'package:spring_bloc/core/routes/app_route.dart';
import 'package:spring_bloc/data/models/request/register_request.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_bloc/verify_otp_cubit.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_bloc/verify_otp_state.dart';
import 'package:spring_bloc/presentation/verify_otp_page/verify_otp_widget/pin_theme.dart';

import 'verify_otp_widget/pin_code.dart' as custom_pin_code;

class VerifyOtpScreen extends StatefulWidget {
  final RegisterRequest request;

  const VerifyOtpScreen({
    super.key,
    required this.request,
  });

  @override
  _VerifyOtpScreenState createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();

  @override
  void dispose() {
    codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<VerifyOtpCubit, VerifyOtpState>(
          listener: (context, state) {
            if (state is VerifyOtpSuccess) {
              context.go(AppRoute.dashboard);
            } else if (state is ResendOtpLoading) {
              EasyLoading.show(status: 'Resending OTP...');
            } else if (state is ResendOtpSuccess) {
              EasyLoading.showSuccess('OTP resent successfully');
            } else if (state is VerifyOtpError) {
              EasyLoading.dismiss();
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: SizedBox(
                width: appWidth(context),
                child: Column(
                  children: [
                    SizedBox(height: 100),
                    Text(
                      'Enter confirmation code',
                      style: H3.copyWith(color: AppColor.neuralDarkDarkest),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'A 4-digit code was sent to \n${widget.request.email}',
                      textAlign: TextAlign.center,
                      style: BODYS.copyWith(color: AppColor.neuralDarkLight),
                    ),
                    SizedBox(height: 40),
                    Form(
                      key: formKey,
                      child: custom_pin_code.PinCode(
                        mainAxisAlignment: MainAxisAlignment.center,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the code';
                          } else if (value.length < 4) {
                            return 'Code must be 4 digits';
                          } else if (state is VerifyOtpError) {
                            return state.error;
                          }
                          return null;
                        },
                        controller: codeController,
                        length: 4,
                        animationType: AnimationType.fade,
                        pinTheme: PinThemeCustom(
                          inactiveColor: AppColor.neuralLightDarkest,
                          activeColor: AppColor.highLightDarkest,
                          selectedFillColor: AppColor.highLightDarkest,
                          selectedColor: AppColor.highLightDarkest,
                          activeFillColor: Colors.white,
                          fieldHeight: 48,
                          fieldWidth: 48,
                          borderWidth: 1,
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        textStyle: BODYM.copyWith(
                          color: AppColor.neuralDarkDarkest,
                        ),
                        cursorColor: AppColor.highLightDarkest,
                        cursorHeight: 16,
                        cursorWidth: 1,
                        animationDuration: const Duration(milliseconds: 300),
                        onChanged: (value) {
                          if (state is VerifyOtpError) {
                            context.read<VerifyOtpCubit>().resetState();
                          }
                        },
                        appContext: context,
                        spacing: 8,
                      ),
                    ),
                    if (state is VerifyOtpLoading) ...[
                      SizedBox(height: 16),
                      CircularProgressIndicator(
                        color: AppColor.highLightDarkest,
                      ),
                    ],
                    SizedBox(height: 100),
                    GestureDetector(
                      onTap: () {
                        if (state is ResendOtpLoading) return;
                        context
                            .read<VerifyOtpCubit>()
                            .resendOtp(request: widget.request);
                      },
                      child: Container(
                        width: appWidth(context),
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.transparent,
                        ),
                        child: Center(
                          child: Text(
                            "Resend code",
                            style: ACTIONM.copyWith(
                              color: AppColor.highLightDarkest,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 24),
                      child: ButtonCommon(
                          text: "Confirm",
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<VerifyOtpCubit>().verifyOtp(
                                    request: widget.request,
                                    otp: codeController.text,
                                  );
                            }
                          }),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
