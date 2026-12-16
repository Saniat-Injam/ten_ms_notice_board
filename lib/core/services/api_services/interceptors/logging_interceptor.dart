import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../utils/logging/logger.dart';

/// Builds a configured Dio [LogInterceptor] routed through [AppLoggerHelper].
LogInterceptor createLoggingInterceptor({
  bool request = true,
  bool requestHeader = true,
  bool requestBody = kDebugMode,
  bool responseHeader = false,
  bool responseBody = kDebugMode,
  bool error = true,
}) {
  return LogInterceptor(
    request: request,
    requestHeader: requestHeader,
    requestBody: requestBody,
    responseHeader: responseHeader,
    responseBody: responseBody,
    error: error,
    logPrint: (object) => AppLoggerHelper.debug(object.toString()),
  );
}
