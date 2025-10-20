import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theming/colors.dart';
import 'package:flutter_application_1/core/theming/styles.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  //the below are things we can change or select when using AppTextFormField
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String hintText; // hintText is required MUST
  final bool? isObscureText;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final TextEditingController? controller;
  // final Function(String?) validator;
  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
    required this.hintText,
    this.isObscureText,
    this.suffixIcon,
    this.backgroundColor,
    this.controller,
    // required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.mainBlue,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(16.0),
            ),
        enabledBorder: enabledBorder ??
            OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.lighterGray,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(16.0),
            ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        hintStyle: hintStyle ?? TextStyles.font14LightGrayRegular,
        hintText: hintText,
        suffixIcon: suffixIcon,
        fillColor: backgroundColor ?? ColorsManager.moreLightGray,
        filled: true,
      ),
      obscureText: isObscureText ?? false,
      style: TextStyles.font14DarkBlueMedium,
      // validator: (value) {
      //   return validator(value);
      // },
    );
  }
}


/*
   * LOGIC EXPLANATION:
   *
   * 1. `final` properties: These are the widget's settings. They are "final"
   * because a StatelessWidget is "immutable" (its configuration can't
   * change after it's created). The values are set ONCE by the constructor.
   *
   * 2. `?` (Nullable) vs `required`:
   * - `?` (like `contentPadding?`): Makes a property OPTIONAL. The user
   * using this widget doesn't have to provide it. If they don't, its
   * value is `null`.
   * - `required` (like `required this.hintText`): Makes a property
   * MANDATORY. The user MUST provide a value.
   *
   * 3. `??` (Null-Coalescing Operator): This is the "default value" operator.
   * In the line: `contentPadding: contentPadding ?? ...`
   * The logic is: "Use the `contentPadding` value IF it's NOT NULL (i.e.,
   * the user passed one in). But IF it IS NULL, use the default
   * `EdgeInsets.symmetric(...)` value instead."
   *
   * This whole pattern makes the widget reusable: `required` for things it
   * can't function without, and `?` with `??` defaults for flexible styling.
   */