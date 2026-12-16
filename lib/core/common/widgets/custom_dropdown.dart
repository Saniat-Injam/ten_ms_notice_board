import 'package:flutter/material.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';
import 'custom_text.dart';

class CustomDropdownField extends StatelessWidget {
  final String? label;
  final String hintText;
  final bool withAsterisk;
  final List<String> items;
  final String selectedValue;
  final Color? borderColor;
  final ValueChanged<String> onChanged;

  const CustomDropdownField({
    super.key,
    this.label,
    required this.hintText,
    this.withAsterisk = false,
    required this.items,
    required this.selectedValue,
    this.borderColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: AppSpacing.dropdownPadding,
          decoration: BoxDecoration(
            color: appColors.inputFill,
            borderRadius: AppSpacing.borderRadiusXs,
            border: Border.all(
              color: borderColor ?? appColors.inputBorder,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomText(
                  textOverflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  text: selectedValue.isEmpty ? hintText : selectedValue,
                  color: selectedValue.isEmpty
                      ? colorScheme.onSurfaceVariant
                      : colorScheme.onSurface,
                ),
              ),
              PopupMenuButton<String>(
                color: appColors.cardBackground,
                onSelected: onChanged,
                shape: RoundedRectangleBorder(
                  borderRadius: AppSpacing.borderRadiusSm,
                ),
                constraints: BoxConstraints(
                  maxWidth: 500.w,
                  maxHeight: 400.h,
                ),
                offset: Offset(0, AppSpacing.xlH),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  size: AppSpacing.mediumIconSize,
                  color: colorScheme.onSurfaceVariant,
                ),
                itemBuilder: (context) {
                  return items.map((item) {
                    return PopupMenuItem<String>(
                      value: item,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: CustomText(
                          text: item,
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                        ),
                      ),
                    );
                  }).toList();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
