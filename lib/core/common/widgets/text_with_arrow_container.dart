import 'package:flutter/material.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';
import 'custom_text.dart';

class TextWithArrow extends StatelessWidget {
  final String? text;
  final double? fontSize;
  final TextOverflow? textOverflow;
  final Color? color;
  final FontWeight? fontWeight;
  final VoidCallback? onTap;

  const TextWithArrow({
    super.key,
    this.text,
    this.fontSize,
    this.textOverflow,
    this.color,
    this.fontWeight,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: AppSpacing.arrowContainerPadding,
        decoration: BoxDecoration(
          borderRadius: AppSpacing.borderRadiusSm,
          border: Border.all(color: colorScheme.primary, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: CustomText(
                text: text ?? '',
                fontSize: fontSize ?? 14.sp,
                textOverflow: TextOverflow.ellipsis,
                color: color ?? colorScheme.onSurface,
                fontWeight: fontWeight ?? FontWeight.w500,
              ),
            ),
            AppSpacing.gapW8,
            Icon(
              Icons.arrow_forward_ios,
              size: AppSpacing.smallIconSize,
              color: colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
