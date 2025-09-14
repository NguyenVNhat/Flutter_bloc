import 'package:flutter/material.dart';
import 'package:spring_bloc/core/config/app_color.dart';

class CheckboxCommon extends StatelessWidget {
  final bool value;
  final VoidCallback onChanged;
  const CheckboxCommon(
      {super.key, required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color:
                value ? AppColor.highLightDarkest : AppColor.neuralLightDarkest,
            width: 1.5,
          ),
          color: value ? AppColor.highLightDarkest : Colors.transparent,
        ),
        child: value
            ? Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
            : null,
      ),
    );
  }
}
