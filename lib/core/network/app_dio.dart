import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/core/services/token/token_service.dart';

class AppDio {
  AppDio({this.tokenService}) {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        contentType: Headers.jsonContentType,
        headers: {
          'Accept': Headers.jsonContentType,
          'Content-Type': Headers.jsonContentType,
        },
      ),
    );
    _addLoggerToDIo();
    _addTokenInterceptor();
  }

  final TokenService? tokenService;
  late final Dio _dio;

  /// بينادى مرة وحدة لما السيرفر يرفض التوكن المحفوظ (401) — لازم تسجيل دخول جديد.
  Future<void> Function()? onUnauthorized;
  var _handlingUnauthorized = false;

  Dio get dio => _dio;

  /// يضيف التوكن لـ Dio (عند فتح التطبيق أو بعد login).
  void addTokenToHeader(String token) {
    if (token.isEmpty) {
      clearTokenFromHeader();
      return;
    }
    log('Added token to Dio headers', name: 'AppDio');
    _dio.options.headers['Authorization'] = 'Bearer $token';
    _handlingUnauthorized = false;
  }

  /// يشيل التوكن (عند logout أو ما في جلسة).
  void clearTokenFromHeader() {
    _dio.options.headers.remove('Authorization');
    log('Cleared Dio Authorization header', name: 'AppDio');
  }

  Map<String, dynamic> usedHeaderPrivate(Map<String, dynamic> addHeader) {
    return {..._dio.options.headers, ...addHeader};
  }

  void _addLoggerToDIo() {
    if (!kDebugMode) return;
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (object) => log('$object', name: 'API'),
      ),
    );
  }

  void _addTokenInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final fromDefaults = _dio.options.headers['Authorization'];
          if (fromDefaults is String && fromDefaults.isNotEmpty) {
            options.headers['Authorization'] = fromDefaults;
            return handler.next(options);
          }

          final service = tokenService;
          if (service != null && await service.hasTokenService()) {
            final token = await service.getTokenService();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          return handler.next(options);
        },
        onError: (DioException err, handler) async {
          if (err.response?.statusCode != 401) {
            return handler.next(err);
          }

          final sentAuth = err.requestOptions.headers['Authorization'];
          final hadToken = sentAuth is String && sentAuth.isNotEmpty;

          final service = tokenService;
          if (service == null) {
            if (hadToken) {
              log(
                '401 with a saved token: the server rejected it '
                '(expired, revoked, or the database was reset)',
                name: 'AppDio',
              );
              clearTokenFromHeader();
              await _notifyUnauthorized();
            } else {
              log('401 without a token: user is not logged in', name: 'AppDio');
            }
            return handler.next(err);
          }

          final refreshToken = await service.getRefreshTokenService();
          final newAccessToken = await _refreshAccessToken(refreshToken);

          if (newAccessToken.isNotEmpty) {
            await service.saveTokenService(newAccessToken);
            addTokenToHeader(newAccessToken);
            err.requestOptions.headers['Authorization'] =
                'Bearer $newAccessToken';
            final cloneReq = await _dio.fetch(err.requestOptions);
            return handler.resolve(cloneReq);
          }

          await service.clearTokenService();
          clearTokenFromHeader();
          await _notifyUnauthorized();
          return handler.reject(
            DioException(
              requestOptions: err.requestOptions,
              error: 'Session expired. Please login again.',
              type: DioExceptionType.unknown,
            ),
          );
        },
      ),
    );
  }

  Future<void> _notifyUnauthorized() async {
    final callback = onUnauthorized;
    if (callback == null || _handlingUnauthorized) return;
    _handlingUnauthorized = true;
    try {
      await callback();
    } catch (e) {
      log('onUnauthorized failed: $e', name: 'AppDio');
    }
  }

  Future<String> _refreshAccessToken(String? refreshToken) async {
    if (refreshToken == null || refreshToken.isEmpty) return '';

    try {
      final response = await _dio.post(
        BaseUrl.refresh,
        data: {'refresh': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map && data['access'] is String) {
          return data['access'] as String;
        }
        if (data is Map && data['token'] is String) {
          return data['token'] as String;
        }
      }
    } catch (e) {
      log('Error refreshing token: $e', name: 'AppDio');
    }
    return '';
  }
}
