import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/models/study_task.dart';
import '../../data/utils/planner_dates.dart';

/// حالة نموذج إضافة/تعديل مهمة (الحقول النصية بتنحفظ بالـ controllers داخل الـ sheet).
class TaskFormState extends Equatable {
  const TaskFormState({
    required this.type,
    required this.date,
    required this.startMinutes,
    required this.durationMin,
    required this.isUrgent,
    this.course,
    this.submitted = false,
  });

  final TaskType type;
  final DateTime date;
  final int startMinutes;
  final int durationMin;
  final bool isUrgent;
  final String? course;

  /// بعد أول محاولة حفظ — لإظهار رسائل الخطأ.
  final bool submitted;

  TaskFormState copyWith({
    TaskType? type,
    DateTime? date,
    int? startMinutes,
    int? durationMin,
    bool? isUrgent,
    String? course,
    bool clearCourse = false,
    bool? submitted,
  }) =>
      TaskFormState(
        type: type ?? this.type,
        date: date ?? this.date,
        startMinutes: startMinutes ?? this.startMinutes,
        durationMin: durationMin ?? this.durationMin,
        isUrgent: isUrgent ?? this.isUrgent,
        course: clearCourse ? null : (course ?? this.course),
        submitted: submitted ?? this.submitted,
      );

  @override
  List<Object?> get props => [type, date, startMinutes, durationMin, isUrgent, course, submitted];
}

class TaskFormCubit extends Cubit<TaskFormState> {
  TaskFormCubit({StudyTask? initial, required DateTime defaultDate})
      : super(initial == null
            ? TaskFormState(
                type: TaskType.study,
                date: dateOnly(defaultDate),
                startMinutes: 16 * 60,
                durationMin: 45,
                isUrgent: false,
              )
            : TaskFormState(
                type: initial.type,
                date: initial.date,
                startMinutes: initial.startMinutes,
                durationMin: initial.durationMin,
                isUrgent: initial.isUrgent,
                course: initial.course,
              ));

  static const durations = [25, 45, 60, 90, 120];

  void setType(TaskType type) => emit(state.copyWith(type: type));
  void setDate(DateTime date) => emit(state.copyWith(date: dateOnly(date)));
  void setStart(int minutes) => emit(state.copyWith(startMinutes: minutes));
  void setDuration(int minutes) => emit(state.copyWith(durationMin: minutes));
  void setUrgent(bool value) => emit(state.copyWith(isUrgent: value));
  void setCourse(String? course) =>
      emit(course == null || course.isEmpty ? state.copyWith(clearCourse: true) : state.copyWith(course: course));
  void markSubmitted() => emit(state.copyWith(submitted: true));
}
