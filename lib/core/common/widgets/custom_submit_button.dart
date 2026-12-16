import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';

class CustomSubmitButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Widget? prefixIcon;
  final Widget? nextIcon;
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? color;
  final Color? textColor;

  const CustomSubmitButton({
    super.key,
    required this.text,
    required this.onTap,
    this.prefixIcon,
    this.nextIcon,
    this.child,
    this.padding,
    this.borderRadius,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final resolvedRadius = borderRadius ?? AppSpacing.borderRadiusLg;
    final resolvedBg = color ?? colorScheme.primary;
    final resolvedFg = textColor ?? colorScheme.onPrimary;

    return Material(
      color: resolvedBg,
      borderRadius: resolvedRadius,
      child: InkWell(
        splashColor: resolvedFg.withValues(alpha: 0.2),
        borderRadius: resolvedRadius,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: padding ?? AppSpacing.buttonPadding,
          decoration: BoxDecoration(
            borderRadius: resolvedRadius,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (prefixIcon != null) ...[
                SizedBox(
                  height: AppSpacing.buttonIconSize,
                  width: AppSpacing.buttonIconSize,
                  child: prefixIcon!,
                ),
                AppSpacing.gapW8,
              ],
              if (child == null)
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: resolvedFg,
                  ),
                ),
              ?child,
              if (nextIcon != null) ...[
                AppSpacing.gapW8,
                SizedBox(
                  width: AppSpacing.buttonIconSize,
                  child: nextIcon!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
