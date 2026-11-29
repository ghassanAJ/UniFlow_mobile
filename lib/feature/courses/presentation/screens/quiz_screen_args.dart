/// معاملات فتح شاشة الكويز (via `GoRouter` extra أو constructor).
class QuizScreenArgs {
  const QuizScreenArgs({
    this.studentId,
    this.courseId,
    this.topic,
    this.numQuestions = 5,
  });

  final String? studentId;
  final String? courseId;
  final String? topic;
  final int numQuestions;
}
