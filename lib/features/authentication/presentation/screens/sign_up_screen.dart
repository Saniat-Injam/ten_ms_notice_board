import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/widgets/custom_text.dart';
import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_spacing.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Center(
            child: CustomText(text: LocaleKeys.screens_sign_up.tr()),
          ),
        ),
      ),
    );
  }
}
