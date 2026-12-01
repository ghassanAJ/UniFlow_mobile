import 'dart:math';

import 'package:equatable/equatable.dart';

import '../utils/planner_dates.dart';

enum TaskType { quiz, lecture, study, assignment, exam }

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
    this.pinned = true,
    this.reason,
    this.sm2CardId,
    this.deadlineDay,
    this.deadlineMinutes,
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

  /// المهام اليدوية مثبتة. كتل الذكاء `false` ووحدها اللي تنعاد جدولتها.
  final bool pinned;

  /// سبب اقتراح الذكاء، إن وُجد.
  final String? reason;

  /// بطاقة المراجعة المتباعدة المرتبطة بالكتلة.
  final String? sm2CardId;

  /// آخر يوم مسموح لإنهاء المهمة. إذا فاضي، اليوم المجدول نفسه.
  final DateTime? deadlineDay;

  /// دقيقة الموعد النهائي ضمن [deadlineDate].
  final int? deadlineMinutes;

  int get endMinutes => startMinutes + durationMin;

  DateTime get deadlineDate => dateOnly(deadlineDay ?? date);

  int get deadlineMinuteOfDay {
    if (deadlineMinutes != null) return deadlineMinutes!;
    if (type == TaskType.exam) return startMinutes;
    if (dueMinutes != null) return dueMinutes!;
    return 24 * 60;
  }

  /// الوقت اللي بينحسب للمهمة بتقدّم اليوم: المكتملة بتحسب مدتها الكاملة (أو الفعلي إذا أكبر).
  int get studiedMinutes => isDone ? max(durationMin, spentMinutes) : spentMinutes;

  int get remainingMinutes => max(0, durationMin - spentMinutes);

  bool endedAt(DateTime now) {
    final end = DateTime(date.year, date.month, date.day).add(Duration(minutes: endMinutes));
    return !end.isAfter(now);
  }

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
    bool? pinned,
    String? reason,
    bool clearReason = false,
    String? sm2CardId,
    bool clearSm2 = false,
    DateTime? deadlineDay,
    bool clearDeadlineDay = false,
    int? deadlineMinutes,
    bool clearDeadlineMinutes = false,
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
        pinned: pinned ?? this.pinned,
        reason: clearReason ? null : (reason ?? this.reason),
        sm2CardId: clearSm2 ? null : (sm2CardId ?? this.sm2CardId),
        deadlineDay: clearDeadlineDay ? null : (deadlineDay ?? this.deadlineDay),
        deadlineMinutes: clearDeadlineMinutes ? null : (deadlineMinutes ?? this.deadlineMinutes),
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
        'pinned': pinned,
        'reason': reason,
        'sm2CardId': sm2CardId,
        'deadlineDay': deadlineDay == null ? null : dayKey(deadlineDay!),
        'deadlineMinutes': deadlineMinutes,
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
        pinned: json['pinned'] as bool? ?? true,
        reason: json['reason'] as String?,
        sm2CardId: json['sm2CardId'] as String?,
        deadlineDay: json['deadlineDay'] == null ? null : parseDayKey(json['deadlineDay'] as String),
        deadlineMinutes: (json['deadlineMinutes'] as num?)?.toInt(),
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
        pinned,
        reason,
        sm2CardId,
        deadlineDay,
        deadlineMinutes,
      ];
}
