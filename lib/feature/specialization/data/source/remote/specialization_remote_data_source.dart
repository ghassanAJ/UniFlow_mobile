import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/specialization/data/models/specialization_model_response.dart';

abstract class SpecializationRemoteDataSource {
  Future<Either<Failure, List<SpecializationModelResponse>>> getSpecializations();
}
