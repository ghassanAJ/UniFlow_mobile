import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';

abstract class TeacherRemoteDataSource {
  Future<Either<Failure, List<TeacherModelResponse>>> getTeachers();

  Future<Either<Failure, TeacherModelResponse>> getTeacherById(int id);
}
