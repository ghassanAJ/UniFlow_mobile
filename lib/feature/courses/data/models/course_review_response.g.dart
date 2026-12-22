// GENERATED CODE - DO NOT MODIFY BY HAND
// (custom fromJson lives in course_review_response.dart)

part of 'course_review_response.dart';

Map<String, dynamic> _$CourseReviewsResponseToJson(
  _CourseReviewsResponse instance,
) => <String, dynamic>{
  'average_rating': instance.averageRating,
  'reviews_count': instance.reviewsCount,
  'reviews': instance.reviews.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$CourseReviewResponseToJson(
  _CourseReviewResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'rating': instance.rating,
  'message': instance.message,
  'published_at': instance.publishedAt,
  'student': {'name': instance.studentName},
};
