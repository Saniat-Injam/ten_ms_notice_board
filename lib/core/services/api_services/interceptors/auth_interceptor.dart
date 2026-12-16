import 'dart:async';

import 'package:dio/dio.dart';

import '../../other_services/storage_service.dart';

typedef TokenProvider = FutureOr<String?> Function();
typedef UnauthorizedCallback = FutureOr<void> Function();

/// Attaches the stored auth token to outgoing requests and triggers
/// logout/session cleanup when an authenticated request receives HTTP 401.
class AuthInterceptor extends Interceptor {
  static const String requiresAuthExtraKey = 'requiresAuth';

  AuthInterceptor({
    TokenProvider? tokenProvider,
    UnauthorizedCallback? onUnauthorized,
  }) : _tokenProvider = tokenProvider ?? (() => StorageService.token),
       _onUnauthorized = onUnauthorized ?? StorageService.logoutUser;

  final TokenProvider _tokenProvider;
  final UnauthorizedCallback? _onUnauthorized;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final requiresAuth = options.extra[requiresAuthExtraKey] != false;
    if (requiresAuth && !options.headers.containsKey('Authorization')) {
      final token = await _tokenProvider();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = token;
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) async {
    if (response.statusCode == 401 &&
        response.requestOptions.extra[requiresAuthExtraKey] != false) {
      await _onUnauthorized?.call();
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401 &&
        err.requestOptions.extra[requiresAuthExtraKey] != false) {
      await _onUnauthorized?.call();
    }
    handler.next(err);
  }
}
