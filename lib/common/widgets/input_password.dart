import 'package:flutter/material.dart';
import 'package:spring_bloc/core/config/app_color.dart';
import 'package:spring_bloc/core/config/text_style.dart';

class InputPassword extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final VoidCallback onTapSuffixIcon;
  final String? labelText;
  final String? Function(String?)? validator;
  const InputPassword({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,
    required this.onTapSuffixIcon,
    this.labelText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Text(
            labelText ?? '',
            style: H5.copyWith(
              color: AppColor.neuralDarkDark,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: controller,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          cursorColor: AppColor.highLightDarkest,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: BODYM.copyWith(
              color: AppColor.neuralDarkLightest,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.neuralDarkLightest),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.neuralDarkLightest),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.highLightDarkest),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColor.errorDark),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColor.errorDark),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.neuralDarkLightest),
            ),
            suffixIcon: InkWell(
              borderRadius: BorderRadius.circular(100),
              onTap: onTapSuffixIcon,
              child: Icon(
                obscureText ? Icons.visibility : Icons.visibility_off,
                color: AppColor.neuralDarkLightest,
              ),
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
