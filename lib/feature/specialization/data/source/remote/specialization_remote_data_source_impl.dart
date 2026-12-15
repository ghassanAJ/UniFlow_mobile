import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/specialization/data/models/specialization_model_response.dart';
import 'package:uniflow/feature/specialization/data/source/remote/specialization_remote_data_source.dart';

class SpecializationRemoteDataSourceImpl
    implements SpecializationRemoteDataSource {
  SpecializationRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, List<SpecializationModelResponse>>>
  getSpecializations() async {
    try {
      final response = await api.get(
        ApiRequest(url: BaseUrl.specializations),
      );

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is! Map) {
          return left(Failure(message: 'Invalid specializations response'));
        }
        final map = Map<String, dynamic>.from(response.body as Map);
        final parsed = SpecializationsListResponse.fromJson(map);
        return right(parsed.specializations);
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load specializations',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }
}
