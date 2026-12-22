// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint

part of 'course_review_response.dart';

mixin _$CourseReviewsResponse {
  double? get averageRating;
  int get reviewsCount;
  List<CourseReviewResponse> get reviews;

  Map<String, dynamic> toJson();
}

class _CourseReviewsResponse implements CourseReviewsResponse {
  const _CourseReviewsResponse({
    this.averageRating,
    this.reviewsCount = 0,
    final List<CourseReviewResponse> reviews = const [],
  }) : _reviews = reviews;

  @override
  final double? averageRating;
  @override
  final int reviewsCount;
  final List<CourseReviewResponse> _reviews;

  @override
  List<CourseReviewResponse> get reviews => _reviews;

  @override
  Map<String, dynamic> toJson() => _$CourseReviewsResponseToJson(this);
}

mixin _$CourseReviewResponse {
  int get id;
  int get rating;
  String get message;
  String? get publishedAt;
  String? get studentName;

  Map<String, dynamic> toJson();
}

class _CourseReviewResponse implements CourseReviewResponse {
  const _CourseReviewResponse({
    required this.id,
    required this.rating,
    required this.message,
    this.publishedAt,
    this.studentName,
  });

  @override
  final int id;
  @override
  final int rating;
  @override
  final String message;
  @override
  final String? publishedAt;
  @override
  final String? studentName;

  @override
  Map<String, dynamic> toJson() => _$CourseReviewResponseToJson(this);
}
