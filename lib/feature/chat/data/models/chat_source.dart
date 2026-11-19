import 'package:equatable/equatable.dart';

/// مصدر (مقطع من محاضرة) استند عليه الجواب.
class ChatSource extends Equatable {
  const ChatSource({
    this.courseId,
    this.courseTitle,
    this.lectureId,
    this.fileName,
    this.page,
    this.score,
    this.snippet = '',
  });

  factory ChatSource.fromJson(Map<String, dynamic> json) => ChatSource(
    courseId: json['course_id'] as String?,
    courseTitle: json['course_title'] as String?,
    lectureId: json['lecture_id'] as String?,
    fileName: json['file_name'] as String?,
    page: json['page']?.toString(),
    score: (json['score'] as num?)?.toDouble(),
    snippet: (json['snippet'] as String?) ?? '',
  );

  final String? courseId;
  final String? courseTitle;
  final String? lectureId;
  final String? fileName;
  final String? page;
  final double? score;
  final String snippet;

  @override
  List<Object?> get props => [
    courseId,
    courseTitle,
    lectureId,
    fileName,
    page,
    score,
    snippet,
  ];
}
