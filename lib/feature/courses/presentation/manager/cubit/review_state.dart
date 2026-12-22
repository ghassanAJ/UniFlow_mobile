import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_review_response.dart';

part 'review_state.freezed.dart';

@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState.initial() = _Initial;
  const factory ReviewState.loading() = _Loading;
  const factory ReviewState.success(CourseReviewsResponse data) = _Success;
  const factory ReviewState.error(String message) = _Error;
}
