import '../datasources/chat_remote_data_source.dart';
import '../datasources/quiz_remote_data_source.dart';
import '../models/chat_request.dart';
import '../models/chat_response.dart';
import '../models/quiz_models.dart';

/// واجهة الشات للطالب — سؤال عبر `/api/chat` + كويز عبر `/api/quiz`.
abstract class ChatRepository {
  Future<ChatResponse> asks({
    required String question,
    required String sessionId,
    String? courseId,
    String? studentId,
  });

  Future<QuizResponse> generateQuiz({
    String? studentId,
    String? courseId,
    String? topic,
    int numQuestions = 5,
  });

  void cancel();
}

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remote, this._quizRemote);

  final ChatRemoteDataSource _remote;
  final QuizRemoteDataSource _quizRemote;

  @override
  Future<ChatResponse> asks({
    required String question,
    required String sessionId,
    String? courseId,
    String? studentId,
  }) =>
      _remote.sendMessages(
        ChatRequest(
          sessionId: sessionId,
          question: question,
          courseId: courseId,
          studentId: studentId,
        ),
      );

  @override
  Future<QuizResponse> generateQuiz({
    String? studentId,
    String? courseId,
    String? topic,
    int numQuestions = 5,
  }) =>
      _quizRemote.generate(
        studentId: studentId,
        courseId: courseId,
        topic: topic,
        numQuestions: numQuestions,
      );

  @override
  void cancel() => _remote.cancel();
}
