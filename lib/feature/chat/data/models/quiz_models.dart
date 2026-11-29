import 'chat_source.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.answerIndex,
    this.explanation = '',
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
        id: (json['id'] as String?) ?? '',
        question: (json['question'] as String?) ?? '',
        options: [
          for (final o in (json['options'] as List<dynamic>? ?? const []))
            o.toString(),
        ],
        answerIndex: (json['answer_index'] as num?)?.toInt() ?? 0,
        explanation: (json['explanation'] as String?) ?? '',
      );

  final String id;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;
}

class QuizResponse {
  const QuizResponse({
    required this.title,
    required this.questions,
    this.topic = '',
    this.allowedCourses = const [],
    this.sources = const [],
  });

  factory QuizResponse.fromJson(Map<String, dynamic> json) {
    final sourcesRaw = json['sources'] ?? json['source'];
    return QuizResponse(
      title: (json['title'] as String?) ?? 'Quiz',
      topic: (json['topic'] as String?) ?? '',
      allowedCourses: [
        for (final c
            in (json['allowed_courses'] as List<dynamic>? ?? const []))
          c.toString(),
      ],
      questions: [
        for (final q in (json['questions'] as List<dynamic>? ?? const []))
          if (q is Map<String, dynamic>) QuizQuestion.fromJson(q),
      ],
      sources: [
        for (final s in (sourcesRaw as List<dynamic>? ?? const []))
          if (s is Map<String, dynamic>) ChatSource.fromJson(s),
      ],
    );
  }

  final String title;
  final String topic;
  final List<String> allowedCourses;
  final List<QuizQuestion> questions;
  final List<ChatSource> sources;
}
