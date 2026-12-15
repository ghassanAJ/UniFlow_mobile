import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/feature/Auth/data/models/me_model_response.dart';

abstract class SessionRemoteDataSource {
  Future<Either<Failure, MeModelResponse>> getMe();

  Future<Either<Failure, String>> logout();
}
