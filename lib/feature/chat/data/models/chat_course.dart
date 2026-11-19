import 'package:equatable/equatable.dart';

class ChatCourse extends Equatable {
  const ChatCourse({required this.courseId, required this.title});

  factory ChatCourse.fromJson(Map<String, dynamic> json) => ChatCourse(
    courseId: json['course_id'] as String,
    title: (json['title'] as String?)?.trim().isNotEmpty == true
        ? json['title'] as String
        : json['course_id'] as String,
  );

  final String courseId;
  final String title;

  @override
  List<Object?> get props => [courseId, title];
}
