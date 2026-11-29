import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:uniflow/core/network/base_url.dart';

import '../models/chat_exception.dart';
import '../models/chat_request.dart';
import '../models/chat_response.dart';

/// Remote محادثة الطالب مع الـ AI فقط (Dio + FastAPI، بدون streaming).
class ChatRemoteDataSource {
  ChatRemoteDataSource({
    required Dio dio,
    String? chatUrl,
    this.timeout = const Duration(seconds: 60),
  }) : _dio = dio,
       _chatUrlOverride = chatUrl {
    _ensureFastApiLogger();
  }

  final Dio _dio;
  final String? _chatUrlOverride;
  final Duration timeout;

  /// يُقرأ من BaseUrl وقت الطلب حتى تغيير host/port يشتغل فورًا
  String get chatUrl => _chatUrlOverride ?? BaseUrl.chat;

  void _ensureFastApiLogger() {
    if (!kDebugMode) return;
    final already = _dio.interceptors.any((i) => i is LogInterceptor);
    if (already) return;
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (object) => log('$object', name: 'FastAPI'),
      ),
    );
  }

  CancelToken? _activeCancelToken;

  void cancel() {
    _activeCancelToken?.cancel('stopped');
    _activeCancelToken = null;
  }

  /// POST سؤال الطالب → جواب كامل.
  Future<ChatResponse> sendMessages(ChatRequest request) async {
    cancel();
    final cancelToken = CancelToken();
    _activeCancelToken = cancelToken;

    try {
      // ثبّت الـ timeouts (كانت تجي 0 وتسبب connection timeout فوري)
      _dio.options.connectTimeout = const Duration(seconds: 20);
      _dio.options.sendTimeout = timeout;
      _dio.options.receiveTimeout = const Duration(seconds: 120);

      final response = await _dio.post<dynamic>(
        chatUrl,
        data: request.toJson(),
        options: Options(
          responseType: ResponseType.json,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 120),
          sendTimeout: timeout,
          headers: {
            Headers.contentTypeHeader: Headers.jsonContentType,
            'Accept': Headers.jsonContentType,
          },
        ),
        cancelToken: cancelToken,
      );

      final status = response.statusCode ?? 0;
      if (status >= 400) {
        throw ChatException.fromStatus(status, _detailFromData(response.data));
      }

      final data = response.data;
      if (data is Map<String, dynamic>) {
        return ChatResponse.fromJson(data);
      }
      if (data is Map) {
        return ChatResponse.fromJson(Map<String, dynamic>.from(data));
      }
      if (data is String) {
        return ChatResponse(answer: data);
      }
      throw const ChatException.unknown();
    } on ChatException {
      rethrow;
    } on DioException catch (e) {
      if (CancelToken.isCancel(e)) {
        throw const ChatException(
          ChatErrorKind.unknown,
          'Stopped.',
        );
      }
      throw _mapDioError(e);
    } catch (_) {
      throw const ChatException.network();
    } finally {
      if (identical(_activeCancelToken, cancelToken)) {
        _activeCancelToken = null;
      }
    }
  }

  ChatException _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ChatException.timeout();
      case DioExceptionType.connectionError:
        return const ChatException.network();
      case DioExceptionType.badResponse:
        final status = e.response?.statusCode ?? 500;
        return ChatException.fromStatus(
          status,
          _detailFromData(e.response?.data),
        );
      case DioExceptionType.cancel:
        return const ChatException(
          ChatErrorKind.unknown,
          'Stopped.',
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
      default:
        return const ChatException.network();
    }
  }

  String? _detailFromData(Object? data) {
    try {
      if (data is String && data.trim().isNotEmpty) return data.trim();
      if (data is Map) {
        final detail = data['detail'] ?? data['message'] ?? data['error'];
        if (detail is String) return detail;
        if (detail is List && detail.isNotEmpty) {
          return detail
              .map((e) => e is Map ? e['msg'] : e?.toString())
              .whereType<String>()
              .join(' • ');
        }
      }
    } catch (_) {}
    return null;
  }
}
