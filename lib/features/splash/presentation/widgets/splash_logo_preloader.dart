import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/utils/constants/logo_paths.dart';

class SplashLogoPreloader {
  SplashLogoPreloader._();

  static Future<void> preload() async {
    final imageProvider = AssetImage(LogoPaths.appLogo);
    final imageStream = imageProvider.resolve(ImageConfiguration.empty);

    final completer = Completer<void>();

    late final ImageStreamListener listener;

    listener = ImageStreamListener(
      (ImageInfo imageInfo, bool synchronousCall) {
        imageInfo.dispose();

        if (!completer.isCompleted) {
          completer.complete();
        }
      },
      onError: (Object error, StackTrace? stackTrace) {
        if (!completer.isCompleted) {
          completer.completeError(error, stackTrace);
        }
      },
    );

    imageStream.addListener(listener);

    try {
      await completer.future;
    } finally {
      imageStream.removeListener(listener);
    }
  }
}
