import 'package:flutter/material.dart';

import 'package:get/get.dart';


import '../../utils/app_color.dart';
import '../../utils/dimensions.dart';
import '../../utils/styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color? color;
  final Color? textColor;
  final Color? iconColor;
  final double? textSize;
  final bool isPasswordField;
  final RxBool? hidePassword;
  final String? Function(String?)? validator;

  // New customizable border colors
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? focusedErrorBorderColor;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.isPasswordField = false,
    this.validator,
    this.hidePassword,
    this.color,
    this.textColor,
    this.textSize,
    this.iconColor,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.focusedErrorBorderColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final enabledColor = enabledBorderColor ?? AppColor.skyBlue;
    final focusedColor = focusedBorderColor ?? AppColor.primaryRed;
    final errorColor = errorBorderColor ?? AppColor.primaryRed;
    final focusedErrorColor = focusedErrorBorderColor ?? AppColor.primaryRed;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: 1.5, color: enabledColor),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: 1.5, color: focusedColor),
    );
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: 1.5, color: errorColor),
    );
    final focusedErrorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: 1.5, color: focusedErrorColor),
    );

    final inputDecoration = InputDecoration(
      hintText: hint,
      hintStyle: kanitSemibold.copyWith(
          color: textColor, fontSize: Dimensions.fontSizeSixteen),
      prefixIcon: Icon(icon, size: 20, color: iconColor),
      suffixIcon: isPasswordField
          ? IconButton(
        icon: Icon(
          hidePassword?.value ?? false
              ? Icons.visibility_off
              : Icons.visibility,
          color: iconColor,
        ),
        onPressed: () => hidePassword?.toggle(),
      )
          : null,
      border: InputBorder.none,
      contentPadding:
      EdgeInsets.symmetric(vertical: Dimensions.paddingSizeTwelve),
      enabledBorder: border,
      focusedBorder: focusedBorder,
      errorBorder: errorBorder,
      focusedErrorBorder: focusedErrorBorder,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeTwelve),
      child: isPasswordField
          ? Obx(() => TextFormField(
        controller: controller,
        obscureText: hidePassword?.value ?? false,
        style: kanitSemibold.copyWith(
            color: textColor,
            fontSize: textSize ?? Dimensions.fontSizeSixteen),
        decoration: inputDecoration,
        validator: validator,
      ))
          : TextFormField(
        controller: controller,
        style: kanitSemibold.copyWith(
            color: textColor,
            fontSize: textSize ?? Dimensions.fontSizeSixteen),
        decoration: inputDecoration,
        validator: validator,
      ),
    );
  }
}
