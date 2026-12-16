import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';

import '../theme/theme.dart';

class ThemeHelper {
  ThemeHelper._();

  static ThemeData getLightTheme() {
    return _configurePlatformTheme(AppTheme.lightTheme);
  }

  static ThemeData getDarkTheme() {
    return _configurePlatformTheme(AppTheme.darkTheme);
  }

  static ThemeData _configurePlatformTheme(ThemeData theme) {
    return theme.copyWith(
      platform: foundation.defaultTargetPlatform,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
