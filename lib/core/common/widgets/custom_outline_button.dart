import 'package:flutter/material.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';
import 'custom_text.dart';

class CustomOutlineButton extends StatelessWidget {
  const CustomOutlineButton({
    super.key,
    this.text,
    this.icon,
    this.borderColor,
    this.containerWidth,
    this.containerPadding,
    required this.onPressed,
  });

  final String? text;
  final Widget? icon;
  final Color? borderColor;
  final double? containerWidth;
  final EdgeInsetsGeometry? containerPadding;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final resolvedBorderColor = borderColor ?? colorScheme.primary;
    final radius = AppSpacing.borderRadiusLg;

    return Material(
      borderRadius: radius,
      color: context.appColors.cardBackground,
      child: InkWell(
        borderRadius: radius,
        splashColor: colorScheme.primary.withValues(alpha: 0.12),
        onTap: onPressed,
        child: Container(
          width: containerWidth,
          padding: containerPadding ?? AppSpacing.buttonPadding,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: resolvedBorderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                SizedBox(
                  height: AppSpacing.buttonIconSize,
                  width: AppSpacing.buttonIconSize,
                  child: icon!,
                ),
                AppSpacing.gapW12,
              ],
              CustomText(
                text: text ?? '',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
