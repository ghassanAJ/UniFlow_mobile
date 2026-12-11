import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/api_response.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';
import 'package:uniflow/feature/announcement/data/source/remote/announecent_remote_data_source.dart';

class AnnoumecementRemoteDataSourceImpl implements AnnounecentRemoteDataSource {
  final API api;

  AnnoumecementRemoteDataSourceImpl({required this.api});

  @override
  Future<Either<Failure, ApiResponse>> getAnnounecementData() async {
    try {
      final response = await api.get(ApiRequest(url: BaseUrl.announcement));
      if(response.statusCode == 200 && response.body != null){
        var data = (response.body as List).map((e) => AnnounecementModelResponse.fromJson(e)).toList();
        print(data);
        return Right(ApiResponse(body: data, statusCode: response.statusCode));
      }else{
        return Left(Failure(message:'An unknown error occurred'));
      }
    } catch (error) {
      return Left(Failure(message: error.toString()));
    }
  }
}
