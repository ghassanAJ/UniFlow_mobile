import 'chat_source.dart';

/// رد FastAPI لمحادثة الطالب (بدون streaming).
class ChatResponse {
  const ChatResponse({
    required this.answer,
    this.sources = const [],
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    final sourcesRaw = json['sources'] ?? json['source'];
    return ChatResponse(
      answer: (json['answer'] as String?) ??
          (json['response'] as String?) ??
          (json['message'] as String?) ??
          '',
      sources: [
        for (final s in (sourcesRaw as List<dynamic>? ?? const []))
          if (s is Map<String, dynamic>) ChatSource.fromJson(s),
      ],
    );
  }

  final String answer;
  final List<ChatSource> sources;
}
