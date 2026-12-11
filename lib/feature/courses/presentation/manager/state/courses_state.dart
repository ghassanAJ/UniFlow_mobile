import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';

part 'courses_state.freezed.dart';

/// الحالات الأربعة: initial / loading / success / failure
enum CoursesStatus { initial, loading, success, failure }

@freezed
abstract class CoursesState with _$CoursesState {
  const factory CoursesState({
    @Default(CoursesStatus.initial) CoursesStatus status,
    @Default([]) List<CourseModel> courses,
    String? error,
    @Default(0) int selectedCategory,
    @Default({}) Set<String> bookmarked,
  }) = _CoursesState;
}
