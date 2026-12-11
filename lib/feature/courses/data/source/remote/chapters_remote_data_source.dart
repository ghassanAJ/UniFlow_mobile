import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/courses/data/models/chapter_model_response.dart';

abstract class ChaptersRemoteDataSource {
  Future<Either<Failure, List<ChapterModelResponse>>> getChapters(int courseId);
}
