import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/courses/data/source/remote/review_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/review_state.dart';

class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit({required this.remoteDataSource})
    : super(const ReviewState.initial());

  final ReviewRemoteDataSource remoteDataSource;

  Future<void> getReviews(int courseId, {bool silent = false}) async {
    if (!silent) emit(const ReviewState.loading());

    final result = await remoteDataSource.getReviews(courseId);

    result.fold(
      (failure) => emit(ReviewState.error(failure.message)),
      (data) => emit(ReviewState.success(data)),
    );
  }

  /// يرجع null عند النجاح، أو رسالة الخطأ.
  Future<String?> submit({
    required int courseId,
    required int rating,
    required String message,
    required bool update,
  }) async {
    var result = update
        ? await remoteDataSource.updateReview(
            courseId: courseId,
            rating: rating,
            message: message,
          )
        : await remoteDataSource.addReview(
            courseId: courseId,
            rating: rating,
            message: message,
          );

    Failure? failure = result.fold((error) => error, (_) => null);
    if (!update && failure?.statusCode == 422) {
      result = await remoteDataSource.updateReview(
        courseId: courseId,
        rating: rating,
        message: message,
      );
      failure = result.fold((error) => error, (_) => null);
    }

    if (failure != null) return failure.message;

    await getReviews(courseId, silent: true);
    return null;
  }
}
