import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/Auth/data/models/me_model_response.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source.dart';

class SessionRemoteDataSourceImpl implements SessionRemoteDataSource {
  SessionRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, MeModelResponse>> getMe() async {
    try {
      final response = await api.get(ApiRequest(url: BaseUrl.me));

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is! Map) {
          return left(Failure(message: 'Invalid profile response'));
        }
        final map = Map<String, dynamic>.from(response.body as Map);
        return right(MeModelResponse.fromJson(map));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load profile',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      final response = await api.post(ApiRequest(url: BaseUrl.logOut));

      if (response.statusCode == 200 || response.statusCode == 204) {
        return right(_message(response.body));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to log out',
        ),
      );
    } catch (e) {
      final failure = Failure.handleError(e);
      if (failure.statusCode == 401) return right('Logged out');
      return left(failure);
    }
  }

  static String _message(dynamic body) {
    if (body is Map && body['message'] != null) {
      return body['message'].toString();
    }
    return 'Logged out';
  }
}
