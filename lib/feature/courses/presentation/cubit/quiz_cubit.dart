import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/chat/data/datasources/quiz_remote_data_source.dart';
import 'package:uniflow/feature/chat/data/models/chat_exception.dart';
import 'package:uniflow/feature/chat/data/models/quiz_models.dart';

import 'quiz_state.dart';

/// Cubit شاشة الكويز — توليد MCQ عبر Dio `POST /api/quiz`.
class QuizCubit extends Cubit<CourseQuizState> {
  QuizCubit({
    required QuizRemoteDataSource remote,
    this.studentId,
    this.courseId,
    this.topic,
    this.numQuestions = 5,
  })  : _remote = remote,
        super(const CourseQuizState());

  final QuizRemoteDataSource _remote;
  final String? studentId;
  final String? courseId;
  final String? topic;
  final int numQuestions;

  Future<void> load() async {
    if (state.status == QuizStatus.loading) return;
    emit(state.copyWith(status: QuizStatus.loading, clearError: true));

    try {
      final quiz = await _remote.generate(
        studentId: studentId,
        courseId: courseId,
        topic: topic,
        numQuestions: numQuestions,
      );

      final questions = <QuizQuestion>[
        for (var i = 0; i < quiz.questions.length; i++)
          QuizQuestion(
            id: quiz.questions[i].id.isNotEmpty
                ? quiz.questions[i].id
                : 'q$i',
            question: quiz.questions[i].question,
            options: quiz.questions[i].options,
            answerIndex: quiz.questions[i].answerIndex,
            explanation: quiz.questions[i].explanation,
          ),
      ];

      emit(
        state.copyWith(
          status: QuizStatus.ready,
          title: quiz.title,
          topic: quiz.topic.isNotEmpty ? quiz.topic : (topic ?? ''),
          questions: questions,
          sources: quiz.sources,
          selections: const {},
          clearError: true,
        ),
      );
    } on ChatException catch (e) {
      emit(
        state.copyWith(
          status: QuizStatus.error,
          errorMessage: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: QuizStatus.error,
          errorMessage: 'Failed to generate quiz. Please try again.',
        ),
      );
    }
  }

  void selectAnswer(String questionId, int optionIndex) {
    if (state.status != QuizStatus.ready) return;
    final next = Map<String, int>.from(state.selections)
      ..[questionId] = optionIndex;
    emit(state.copyWith(selections: next));
  }

  /// يرجع `false` إذا لسا في أسئلة بدون جواب (إلا إذا [force]).
  bool submit({bool force = false}) {
    if (state.status != QuizStatus.ready) return false;
    final unanswered = state.questions.length - state.selections.length;
    if (!force && unanswered > 0) return false;
    emit(state.copyWith(status: QuizStatus.submitted));
    return true;
  }
}
