import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextStyle? hintTextStyle;
  final ValueChanged<String>? onChanged;
  final Color? containerColor;
  final Color? containerBorderColor;
  final double? containerBorderWidth;
  final int? maxLines;
  final bool readonly;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final Widget? prefixIcon;
  final String? prefixIconPath;
  final String? prefixText;
  final TextStyle? prefixTextStyle;
  final Widget? suffixIcon;
  final String? suffixIconPath;
  final String? suffixText;
  final TextStyle? suffixTextStyle;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? focusedErrorBorder;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.hintTextStyle,
    this.onChanged,
    this.containerColor,
    this.containerBorderColor,
    this.containerBorderWidth,
    this.maxLines,
    this.readonly = false,
    this.obscureText = false,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.prefixIcon,
    this.prefixIconPath,
    this.prefixText,
    this.prefixTextStyle,
    this.suffixIcon,
    this.suffixIconPath,
    this.suffixText,
    this.suffixTextStyle,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.focusedErrorBorder,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: containerColor ?? appColors.inputFill,
        border: Border.all(
          color: containerBorderColor ?? appColors.inputBorder,
          width: containerBorderWidth ?? 1,
        ),
        borderRadius: AppSpacing.borderRadiusSm,
      ),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        readOnly: readonly,
        obscureText: obscureText,
        maxLines: maxLines ?? 1,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: colorScheme.onSurface,
        ),
        decoration: InputDecoration(
          filled: false,
          hintText: hintText,
          hintStyle: hintTextStyle ??
              GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
          prefixText: prefixText != null ? '$prefixText  ' : null,
          prefixStyle: prefixTextStyle ??
              GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
          prefixIcon: prefixIcon ??
              (prefixIconPath != null
                  ? Padding(
                      padding: AppSpacing.inputIconPadding,
                      child: Image.asset(prefixIconPath!, width: 26.w),
                    )
                  : null),
          suffixIcon: suffixIcon ??
              (suffixIconPath != null
                  ? Padding(
                      padding: AppSpacing.inputIconPadding,
                      child: Image.asset(suffixIconPath!, width: 26.w),
                    )
                  : null),
          suffixText: suffixText != null ? '  $suffixText' : null,
          suffixStyle: suffixTextStyle ??
              GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
              ),
          border: border ?? InputBorder.none,
          focusedBorder: focusedBorder ?? InputBorder.none,
          focusedErrorBorder: focusedErrorBorder ?? InputBorder.none,
          enabledBorder: enabledBorder ?? InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: AppSpacing.inputContentPadding,
        ),
      ),
    );
  }
}
