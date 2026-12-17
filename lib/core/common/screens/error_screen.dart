import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../localization/locale_keys.g.dart';

import '../../utils/constants/app_sizer.dart';
import '../../utils/constants/app_spacing.dart';
import '../../utils/theme/custom_themes/app_color_extension.dart';
import '../widgets/custom_text.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Center(
            child: CustomText(
              text: LocaleKeys.common_error_screen.tr(),
              fontSize: 16.sp,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
