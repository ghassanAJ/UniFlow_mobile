import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';

part 'course_details_state.freezed.dart';

/// الحالات الأربعة: initial / loading / success / failure
enum CourseDetailsStatus { initial, loading, success, failure }

@freezed
abstract class CourseDetailsState with _$CourseDetailsState {
  const factory CourseDetailsState({
    @Default(CourseDetailsStatus.initial) CourseDetailsStatus status,
    CourseModel? course,
    @Default([]) List<CourseChapterModel> chapters,
    @Default(false) bool isChaptersLoading,
    String? error,
  }) = _CourseDetailsState;
}
