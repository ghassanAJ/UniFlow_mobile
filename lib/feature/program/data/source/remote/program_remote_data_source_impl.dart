import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/program/data/models/program_add_response.dart';
import 'package:uniflow/feature/program/data/source/remote/program_remote_data_source.dart';

class ProgramRemoteDataSourceImpl implements ProgramRemoteDataSource {
  ProgramRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, ProgramAddResponse>> addCourse({
    required int studentUserId,
    required int courseId,
    required int semester,
  }) async {
    try {
      final response = await api.post(
        ApiRequest(
          url: BaseUrl.studentProgram(studentUserId),
          body: {'semester': semester, 'course_id': courseId},
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final map = response.body is Map
            ? Map<String, dynamic>.from(response.body as Map)
            : <String, dynamic>{};
        return right(ProgramAddResponse.fromJson(map));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to add course',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }
}
