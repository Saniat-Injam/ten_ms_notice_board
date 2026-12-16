import 'package:flutter/material.dart';
import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_sizer.dart';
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
    return GestureDetector(
      onTap: onTap,
      child:
      Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.primary, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // CustomText Widget
            Flexible(
              child: CustomText(
                text: text ?? '',
                fontSize: fontSize ?? 14.sp,
                textOverflow: TextOverflow.ellipsis,
                color: AppColors.textPrimary,
                fontWeight: fontWeight ?? FontWeight.w500
              ),
            ),
            SizedBox(width: 8.w),
            // Arrow Icon
            Icon(
              Icons.arrow_forward_ios,
              size: 16.w,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
