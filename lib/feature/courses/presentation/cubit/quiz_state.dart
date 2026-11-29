import 'package:equatable/equatable.dart';
import 'package:uniflow/feature/chat/data/models/chat_source.dart';
import 'package:uniflow/feature/chat/data/models/quiz_models.dart';

enum QuizStatus { initial, loading, ready, error, submitted }

class CourseQuizState extends Equatable {
  const CourseQuizState({
    this.status = QuizStatus.initial,
    this.title = 'Quiz',
    this.topic = '',
    this.questions = const [],
    this.selections = const {},
    this.sources = const [],
    this.errorMessage,
    this.passingPercent = 80,
    this.duration = const Duration(minutes: 10),
    this.pointsPerQuestion = 2,
  });

  final QuizStatus status;
  final String title;
  final String topic;
  final List<QuizQuestion> questions;
  final Map<String, int> selections;
  final List<ChatSource> sources;
  final String? errorMessage;
  final int passingPercent;
  final Duration duration;
  final int pointsPerQuestion;

  int get answeredCount => selections.length;

  int get totalPoints => questions.length * pointsPerQuestion;

  int get score {
    if (status != QuizStatus.submitted) return 0;
    var n = 0;
    for (final q in questions) {
      if (selections[q.id] == q.answerIndex) n++;
    }
    return n;
  }

  int get scorePercent {
    if (questions.isEmpty) return 0;
    return ((score / questions.length) * 100).round();
  }

  bool get passed => scorePercent >= passingPercent;

  CourseQuizState copyWith({
    QuizStatus? status,
    String? title,
    String? topic,
    List<QuizQuestion>? questions,
    Map<String, int>? selections,
    List<ChatSource>? sources,
    String? errorMessage,
    bool clearError = false,
    int? passingPercent,
    Duration? duration,
    int? pointsPerQuestion,
  }) =>
      CourseQuizState(
        status: status ?? this.status,
        title: title ?? this.title,
        topic: topic ?? this.topic,
        questions: questions ?? this.questions,
        selections: selections ?? this.selections,
        sources: sources ?? this.sources,
        errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
        passingPercent: passingPercent ?? this.passingPercent,
        duration: duration ?? this.duration,
        pointsPerQuestion: pointsPerQuestion ?? this.pointsPerQuestion,
      );

  @override
  List<Object?> get props => [
        status,
        title,
        topic,
        questions,
        selections,
        sources,
        errorMessage,
        passingPercent,
        duration,
        pointsPerQuestion,
      ];
}
