import 'package:dio/dio.dart';

import '../../../models/response_data.dart';
import '../../../utils/logging/logger.dart';
import 'response_handler.dart';

/// Maps [DioException] and unexpected failures into a normalized [ResponseData].
class ApiErrorHandler {
  const ApiErrorHandler._();

  static ResponseData handle(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.transformTimeout:
          return ResponseData.failure(
            statusCode: 408,
            errorMessage:
                'Request timed out. Please check your internet connection and try again.',
          );
        case DioExceptionType.badResponse:
          if (error.response != null) {
            return ApiResponseHandler.handle(error.response!);
          }
          break;
        case DioExceptionType.connectionError:
          return ResponseData.failure(
            statusCode: 500,
            errorMessage:
                'Network error occurred. Please check your connection and try again.',
          );
        case DioExceptionType.cancel:
          return ResponseData.failure(
            statusCode: 499,
            errorMessage: 'Request was cancelled.',
          );
        case DioExceptionType.badCertificate:
          return ResponseData.failure(
            statusCode: 495,
            errorMessage: 'SSL certificate verification failed.',
          );
        case DioExceptionType.unknown:
          break;
      }

      return ResponseData.failure(
        statusCode: error.response?.statusCode ?? 500,
        errorMessage: 'Unexpected error occurred. Please try again later.',
        data: error.response?.data,
      );
    }

    AppLoggerHelper.error('Unexpected Request Error', error);
    return ResponseData.failure(
      statusCode: 500,
      errorMessage: 'Unexpected error occurred. Please try again later.',
    );
  }
}
