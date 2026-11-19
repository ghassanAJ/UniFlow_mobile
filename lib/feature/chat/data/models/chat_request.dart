class ChatRequest {
  const ChatRequest({
    required this.sessionId,
    required this.question,
    this.studentId,
    this.courseId,
  });

  final String sessionId;
  final String question;
  final String? studentId;
  final String? courseId;

  Map<String, dynamic> toJson() => {
        'session_id': sessionId,
        'question': question,
        if (studentId != null && studentId!.isNotEmpty) 'student_id': studentId,
        if (courseId != null && courseId!.isNotEmpty) 'course_id': courseId,
      };
}
