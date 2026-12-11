import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';

abstract class CoursesRemoteDataSource {
  Future<Either<Failure, CoursesListResponse>> getCourses();

  Future<Either<Failure, CourseDetailsResponse>> getCourseById(int id);

  Future<Either<Failure, CoursesChaptersResponse>> getCourseChapters(int id);
}
