import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../models/response_data.dart';
import 'handlers/error_handler.dart';
import 'handlers/response_handler.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

export 'package:dio/dio.dart'
    show
        CancelToken,
        FileAccessMode,
        FormData,
        MultipartFile,
        Options,
        ProgressCallback;

/// Centralized HTTP client built on top of [Dio] best practices:
/// - [AuthInterceptor] for automatic token injection and 401 handling
/// - Dio's built-in [LogInterceptor] for request/response/error logging
/// - [CancelToken] support on every endpoint call
/// - Global [BaseOptions] timeouts with per-request timeout overrides
/// - Built-in upload/download progress callbacks, `download`, and `FormData` multipart
class NetworkCaller {
  static const Duration defaultTimeout = Duration(seconds: 10);

  final Dio _dio;

  NetworkCaller({
    Dio? dio,
    String baseUrl = '',
    Duration connectTimeout = defaultTimeout,
    Duration receiveTimeout = defaultTimeout,
    Duration sendTimeout = defaultTimeout,
    Map<String, dynamic>? defaultHeaders,
    bool enableLogging = kDebugMode,
    List<Interceptor> interceptors = const [],
    TokenProvider? tokenProvider,
    UnauthorizedCallback? onUnauthorized,
    HttpClientAdapter? httpClientAdapter,
  }) : _dio =
           dio ??
           _buildDefaultDio(
             baseUrl: baseUrl,
             connectTimeout: connectTimeout,
             receiveTimeout: receiveTimeout,
             sendTimeout: sendTimeout,
             defaultHeaders: defaultHeaders,
             enableLogging: enableLogging,
             interceptors: interceptors,
             tokenProvider: tokenProvider,
             onUnauthorized: onUnauthorized,
             httpClientAdapter: httpClientAdapter,
           );

  /// Exposes the underlying [Dio] client for advanced configuration if needed.
  Dio get client => _dio;

  /// Creates a Dio [CancelToken] that can cancel one or more requests.
  CancelToken createCancelToken() => CancelToken();

  /// Closes the underlying [Dio] client and releases active connections.
  void close({bool force = false}) => _dio.close(force: force);

  static Dio _buildDefaultDio({
    required String baseUrl,
    required Duration connectTimeout,
    required Duration receiveTimeout,
    required Duration sendTimeout,
    required Map<String, dynamic>? defaultHeaders,
    required bool enableLogging,
    required List<Interceptor> interceptors,
    required TokenProvider? tokenProvider,
    required UnauthorizedCallback? onUnauthorized,
    HttpClientAdapter? httpClientAdapter,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        sendTimeout: sendTimeout,
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
        headers: defaultHeaders,
      ),
    );

    if (httpClientAdapter != null) {
      dio.httpClientAdapter = httpClientAdapter;
    }

    dio.interceptors.addAll([
      AuthInterceptor(
        tokenProvider: tokenProvider,
        onUnauthorized: onUnauthorized,
      ),
      ...interceptors,
      // LogInterceptor is added last so it logs headers mutated by earlier interceptors.
      if (enableLogging) createLoggingInterceptor(),
    ]);

    return dio;
  }

  /// Sends an HTTP GET request.
  Future<ResponseData> getRequest(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.get<dynamic>(
      endpoint,
      queryParameters: queryParameters,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Sends an HTTP POST request.
  Future<ResponseData> postRequest(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.post<dynamic>(
      endpoint,
      data: body,
      queryParameters: queryParameters,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Sends an HTTP PUT request.
  Future<ResponseData> putRequest(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.put<dynamic>(
      endpoint,
      data: body,
      queryParameters: queryParameters,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Sends an HTTP PATCH request.
  Future<ResponseData> patchRequest(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.patch<dynamic>(
      endpoint,
      data: body,
      queryParameters: queryParameters,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Sends an HTTP DELETE request.
  Future<ResponseData> deleteRequest(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.delete<dynamic>(
      endpoint,
      data: body,
      queryParameters: queryParameters,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
    ),
  );

  /// Downloads a file to [savePath] with optional progress and cancellation.
  Future<ResponseData> downloadRequest(
    String endpoint,
    dynamic savePath, {
    Map<String, dynamic>? queryParameters,
    Object? body,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    bool deleteOnError = true,
    FileAccessMode fileAccessMode = FileAccessMode.write,
    String lengthHeader = Headers.contentLengthHeader,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) => _execute(
    () => _dio.download(
      endpoint,
      savePath,
      queryParameters: queryParameters,
      data: body,
      options: _mergeOptions(
        options: options,
        token: token,
        headers: headers,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        requiresAuth: requiresAuth,
      ),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      deleteOnError: deleteOnError,
      fileAccessMode: fileAccessMode,
      lengthHeader: lengthHeader,
    ),
  );

  /// Sends a `multipart/form-data` request using Dio's [FormData] and [MultipartFile].
  ///
  /// Pass either a pre-built [formData] or a [fields] map (which may include
  /// [MultipartFile] or `List<MultipartFile>` values) converted via [FormData.fromMap].
  Future<ResponseData> multipartRequest(
    String endpoint, {
    FormData? formData,
    Map<String, dynamic>? fields,
    String method = 'POST',
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, dynamic>? headers,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) {
    assert(
      formData != null || fields != null,
      'Provide either formData or fields for a multipart request.',
    );

    final payload = formData ?? FormData.fromMap(fields ?? const {});

    return _execute(
      () => _dio.request<dynamic>(
        endpoint,
        data: payload,
        queryParameters: queryParameters,
        options: _mergeOptions(
          options: options,
          method: method.toUpperCase(),
          token: token,
          headers: headers,
          connectTimeout: connectTimeout,
          sendTimeout: sendTimeout,
          receiveTimeout: receiveTimeout,
          requiresAuth: requiresAuth,
        ),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      ),
    );
  }

  Future<ResponseData> _execute(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      final response = await request();
      return ApiResponseHandler.handle(response);
    } catch (error) {
      return ApiErrorHandler.handle(error);
    }
  }

  Options? _mergeOptions({
    Options? options,
    String? method,
    String? token,
    Map<String, dynamic>? headers,
    Duration? connectTimeout,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    bool requiresAuth = true,
  }) {
    final hasToken = token != null && token.isNotEmpty;
    final Map<String, dynamic>? mergedHeaders = (headers != null || hasToken)
        ? <String, dynamic>{
            ...?options?.headers,
            ...?headers,
            if (hasToken) 'Authorization': token,
          }
        : null;

    final Map<String, dynamic>? mergedExtra = !requiresAuth
        ? <String, dynamic>{
            ...?options?.extra,
            AuthInterceptor.requiresAuthExtraKey: false,
          }
        : null;

    final hasOverrides =
        options != null ||
        method != null ||
        mergedHeaders != null ||
        mergedExtra != null ||
        connectTimeout != null ||
        sendTimeout != null ||
        receiveTimeout != null;

    if (!hasOverrides) return null;

    return (options ?? Options()).copyWith(
      method: method,
      headers: mergedHeaders,
      extra: mergedExtra,
      connectTimeout: connectTimeout,
      sendTimeout: sendTimeout,
      receiveTimeout: receiveTimeout,
    );
  }
}
