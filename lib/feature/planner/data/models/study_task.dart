import 'dart:math';

import 'package:equatable/equatable.dart';

import '../utils/planner_dates.dart';

enum TaskType { quiz, lecture, study, assignment }

/// مهمة / جلسة دراسة بالأجندة.
class StudyTask extends Equatable {
  const StudyTask({
    required this.id,
    required this.title,
    required this.date,
    required this.startMinutes,
    required this.durationMin,
    this.course,
    this.description = '',
    this.type = TaskType.study,
    this.isUrgent = false,
    this.isDone = false,
    this.spentMinutes = 0,
    this.dueMinutes,
  });

  final String id;
  final String title;

  /// اليوم (بدون ساعة).
  final DateTime date;

  /// وقت البداية بالدقائق منذ منتصف الليل (14:00 = 840).
  final int startMinutes;
  final int durationMin;
  final String? course;
  final String description;
  final TaskType type;
  final bool isUrgent;
  final bool isDone;

  /// دقائق تركيز تم تسجيلها على هالمهمة من جلسات التركيز.
  final int spentMinutes;

  /// موعد التسليم (Due 11:59 PM) — اختياري.
  final int? dueMinutes;

  int get endMinutes => startMinutes + durationMin;

  /// الوقت اللي بينحسب للمهمة بتقدّم اليوم: المكتملة بتحسب مدتها الكاملة (أو الفعلي إذا أكبر).
  int get studiedMinutes => isDone ? max(durationMin, spentMinutes) : spentMinutes;

  StudyTask copyWith({
    String? title,
    DateTime? date,
    int? startMinutes,
    int? durationMin,
    String? course,
    bool clearCourse = false,
    String? description,
    TaskType? type,
    bool? isUrgent,
    bool? isDone,
    int? spentMinutes,
    int? dueMinutes,
    bool clearDue = false,
  }) =>
      StudyTask(
        id: id,
        title: title ?? this.title,
        date: date ?? this.date,
        startMinutes: startMinutes ?? this.startMinutes,
        durationMin: durationMin ?? this.durationMin,
        course: clearCourse ? null : (course ?? this.course),
        description: description ?? this.description,
        type: type ?? this.type,
        isUrgent: isUrgent ?? this.isUrgent,
        isDone: isDone ?? this.isDone,
        spentMinutes: spentMinutes ?? this.spentMinutes,
        dueMinutes: clearDue ? null : (dueMinutes ?? this.dueMinutes),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': dayKey(date),
        'startMinutes': startMinutes,
        'durationMin': durationMin,
        'course': course,
        'description': description,
        'type': type.name,
        'isUrgent': isUrgent,
        'isDone': isDone,
        'spentMinutes': spentMinutes,
        'dueMinutes': dueMinutes,
      };

  factory StudyTask.fromJson(Map<String, dynamic> json) => StudyTask(
        id: json['id'] as String,
        title: json['title'] as String,
        date: parseDayKey(json['date'] as String),
        startMinutes: (json['startMinutes'] as num).toInt(),
        durationMin: (json['durationMin'] as num).toInt(),
        course: json['course'] as String?,
        description: (json['description'] as String?) ?? '',
        type: TaskType.values.firstWhere(
          (t) => t.name == json['type'],
          orElse: () => TaskType.study,
        ),
        isUrgent: json['isUrgent'] == true,
        isDone: json['isDone'] == true,
        spentMinutes: (json['spentMinutes'] as num?)?.toInt() ?? 0,
        dueMinutes: (json['dueMinutes'] as num?)?.toInt(),
      );

  @override
  List<Object?> get props => [
        id,
        title,
        date,
        startMinutes,
        durationMin,
        course,
        description,
        type,
        isUrgent,
        isDone,
        spentMinutes,
        dueMinutes,
      ];
}
