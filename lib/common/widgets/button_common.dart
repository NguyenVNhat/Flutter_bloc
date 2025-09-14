import 'package:flutter/material.dart';
import 'package:spring_bloc/core/config/app_color.dart';
import 'package:spring_bloc/core/config/app_size.dart';
import 'package:spring_bloc/core/config/text_style.dart';

class ButtonCommon extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const ButtonCommon({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: appWidth(context),
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColor.highLightDarkest,
        ),
        child: Center(
          child: Text(
            text,
            style: ACTIONM.copyWith(
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
