import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/courses/data/models/course_review_response.dart';

abstract class ReviewRemoteDataSource {
  Future<Either<Failure, CourseReviewsResponse>> getReviews(int courseId);

  Future<Either<Failure, String>> addReview({
    required int courseId,
    required int rating,
    required String message,
  });

  Future<Either<Failure, String>> updateReview({
    required int courseId,
    required int rating,
    required String message,
  });
}
