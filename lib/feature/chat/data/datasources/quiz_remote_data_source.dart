import 'package:dio/dio.dart';
import 'package:uniflow/core/network/base_url.dart';

import '../models/chat_exception.dart';
import '../models/quiz_models.dart';

/// توليد كويز من محاضرات الطالب عبر FastAPI `/api/quiz`.
class QuizRemoteDataSource {
  QuizRemoteDataSource({
    required Dio dio,
    String? quizUrl,
    this.timeout = const Duration(seconds: 120),
  }) : _dio = dio,
       _quizUrlOverride = quizUrl;

  final Dio _dio;
  final String? _quizUrlOverride;
  final Duration timeout;

  String get quizUrl => _quizUrlOverride ?? BaseUrl.quiz;

  Future<QuizResponse> generate({
    String? studentId,
    String? courseId,
    String? topic,
    String? lectureId,
    int numQuestions = 5,
  }) async {
    _dio.options.connectTimeout = const Duration(seconds: 20);
    _dio.options.receiveTimeout = timeout;
    _dio.options.sendTimeout = timeout;

    try {
      final response = await _dio.post<dynamic>(
        quizUrl,
        data: {
          if (studentId != null && studentId.isNotEmpty) 'student_id': studentId,
          if (courseId != null && courseId.isNotEmpty) 'course_id': courseId,
          if (topic != null && topic.isNotEmpty) 'topic': topic,
          if (lectureId != null && lectureId.isNotEmpty) 'lecture_id': lectureId,
          'num_questions': numQuestions,
        },
        options: Options(
          responseType: ResponseType.json,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: timeout,
          sendTimeout: timeout,
          headers: {
            Headers.contentTypeHeader: Headers.jsonContentType,
            'Accept': Headers.jsonContentType,
          },
        ),
      );

      final status = response.statusCode ?? 0;
      if (status >= 400) {
        throw ChatException.fromStatus(status, response.data?.toString());
      }
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return QuizResponse.fromJson(data);
      }
      if (data is Map) {
        return QuizResponse.fromJson(Map<String, dynamic>.from(data));
      }
      throw const ChatException.unknown();
    } on ChatException {
      rethrow;
    } on DioException catch (e) {
      final status = e.response?.statusCode ?? 0;
      if (status > 0) {
        throw ChatException.fromStatus(status, e.response?.data?.toString());
      }
      throw const ChatException.network();
    }
  }
}
