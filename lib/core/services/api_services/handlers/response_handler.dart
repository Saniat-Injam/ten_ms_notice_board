import 'package:dio/dio.dart';

import '../../../models/response_data.dart';

/// Maps a Dio [Response] into the application's [ResponseData] contract.
class ApiResponseHandler {
  const ApiResponseHandler._();

  static ResponseData handle(Response<dynamic> response) {
    final statusCode = response.statusCode ?? 500;
    final data = response.data;

    if (statusCode >= 200 && statusCode < 300) {
      return ResponseData.success(statusCode: statusCode, data: data);
    }

    final errorMessage = switch (statusCode) {
      400 =>
        _extractErrorMessage(data) ??
            'There was an issue with your request. Please try again.',
      401 => 'You are not authorized. Please log in to continue.',
      403 => 'You do not have permission to access this resource.',
      404 => 'The resource you are looking for was not found.',
      408 =>
        'Request timed out. Please check your internet connection and try again.',
      500 => 'Internal server error. Please try again later.',
      _ =>
        _extractErrorMessage(data) ?? 'Something went wrong. Please try again.',
    };

    return ResponseData.failure(
      statusCode: statusCode,
      errorMessage: errorMessage,
      data: data,
    );
  }

  static String? _extractErrorMessage(dynamic data) {
    if (data is Map) {
      final raw = data['error'] ?? data['message'];
      if (raw != null) {
        final message = raw.toString().trim();
        if (message.isNotEmpty) return message;
      }
    }
    return null;
  }
}
