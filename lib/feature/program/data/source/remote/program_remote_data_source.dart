import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/program/data/models/program_add_response.dart';

abstract class ProgramRemoteDataSource {
  Future<Either<Failure, ProgramAddResponse>> addCourse({
    required int studentUserId,
    required int courseId,
    required int semester,
  });
}
