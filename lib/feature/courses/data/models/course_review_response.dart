import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';

part 'course_review_response.freezed.dart';
part 'course_review_response.g.dart';

@freezed
abstract class CourseReviewsResponse with _$CourseReviewsResponse {
  const factory CourseReviewsResponse({
    double? averageRating,
    @Default(0) int reviewsCount,
    @Default([]) List<CourseReviewResponse> reviews,
  }) = _CourseReviewsResponse;

  factory CourseReviewsResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['reviews'];
    final reviews = <CourseReviewResponse>[];
    if (raw is List) {
      for (final item in raw) {
        final map = asJsonMap(item);
        if (map == null) continue;
        reviews.add(CourseReviewResponse.fromJson(map));
      }
    }
    return CourseReviewsResponse(
      averageRating: asJsonDouble(json['average_rating']),
      reviewsCount: asJsonInt(json['reviews_count']) ?? reviews.length,
      reviews: reviews,
    );
  }
}

@freezed
abstract class CourseReviewResponse with _$CourseReviewResponse {
  const factory CourseReviewResponse({
    required int id,
    required int rating,
    required String message,
    String? publishedAt,
    String? studentName,
  }) = _CourseReviewResponse;

  factory CourseReviewResponse.fromJson(Map<String, dynamic> json) {
    final student = asJsonMap(json['student']);
    return CourseReviewResponse(
      id: asJsonInt(json['id']) ?? 0,
      rating: asJsonInt(json['rating']) ?? 0,
      message: asJsonString(json['message']) ?? '',
      publishedAt: asJsonString(json['published_at']),
      studentName: asJsonString(student?['name']),
    );
  }
}
