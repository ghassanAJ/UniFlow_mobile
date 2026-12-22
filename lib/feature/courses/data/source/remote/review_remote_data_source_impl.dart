import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';
import 'package:uniflow/feature/courses/data/models/course_review_response.dart';
import 'package:uniflow/feature/courses/data/source/remote/review_remote_data_source.dart';

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  ReviewRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, CourseReviewsResponse>> getReviews(int courseId) async {
    try {
      final response = await api.get(
        ApiRequest(url: BaseUrl.courseReviews(courseId)),
      );

      if (response.statusCode == 200 && response.body != null) {
        final map = asJsonMap(response.body);
        if (map == null) {
          return left(Failure(message: 'Invalid reviews response'));
        }
        return right(CourseReviewsResponse.fromJson(map));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load reviews',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }

  @override
  Future<Either<Failure, String>> addReview({
    required int courseId,
    required int rating,
    required String message,
  }) {
    return _submit(
      courseId: courseId,
      rating: rating,
      message: message,
      update: false,
    );
  }

  @override
  Future<Either<Failure, String>> updateReview({
    required int courseId,
    required int rating,
    required String message,
  }) {
    return _submit(
      courseId: courseId,
      rating: rating,
      message: message,
      update: true,
    );
  }

  Future<Either<Failure, String>> _submit({
    required int courseId,
    required int rating,
    required String message,
    required bool update,
  }) async {
    try {
      final request = ApiRequest(
        url: BaseUrl.courseReviews(courseId),
        body: {'rating': rating, 'message': message},
      );
      final response = update ? await api.put(request) : await api.post(request);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final map = asJsonMap(response.body);
        final text = asJsonString(map?['message']);
        return right(
          text?.trim().isNotEmpty == true ? text!.trim() : 'Review saved',
        );
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to save review',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }
}
