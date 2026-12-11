import 'package:dartz/dartz.dart';
// import 'package:dio/dio.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_response.dart';
// import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';

abstract class AnnounecentRemoteDataSource {
  Future<Either<Failure, ApiResponse>> getAnnounecementData();
}
