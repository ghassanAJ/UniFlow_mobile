import '../datasources/chat_remote_data_source.dart';
import '../models/chat_request.dart';
import '../models/chat_response.dart';

/// واجهة الشات للطالب — سؤال واحد عبر Dio (FastAPI بدون streaming).
abstract class ChatRepository {
  Future<ChatResponse> asks({
    required String question,
    required String sessionId,
    String? courseId,
    String? studentId,
  });

  void cancel();
}

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remote);

  final ChatRemoteDataSource _remote;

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
  void cancel() => _remote.cancel();
}
