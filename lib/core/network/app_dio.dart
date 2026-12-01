import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:uniflow/core/network/app_url.dart';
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

  Dio get dio => _dio;

  /// يضيف التوكن لـ Dio (عند فتح التطبيق أو بعد login).
  void addTokenToHeader(String token) {
    if (token.isEmpty) {
      clearTokenFromHeader();
      return;
    }
    log('Added token to Dio headers', name: 'AppDio');
    _dio.options.headers['Authorization'] = 'Bearer $token';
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

          final service = tokenService;
          if (service == null) {
            clearTokenFromHeader();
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

  Future<String> _refreshAccessToken(String? refreshToken) async {
    if (refreshToken == null || refreshToken.isEmpty) return '';

    try {
      final response = await _dio.post(
        AppUrls.refreashToken,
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
