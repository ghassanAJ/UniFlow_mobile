import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';

class TeacherRemoteDataSourceImpl implements TeacherRemoteDataSource {
  TeacherRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, List<TeacherModelResponse>>> getTeachers() async {
    try {
      final response = await api.get(ApiRequest(url: BaseUrl.teachers));

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is! Map) {
          return left(Failure(message: 'Invalid teachers response'));
        }
        final map = Map<String, dynamic>.from(response.body as Map);
        final parsed = TeachersListResponse.fromJson(map);
        return right(parsed.teachers);
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load teachers',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }

  @override
  Future<Either<Failure, TeacherModelResponse>> getTeacherById(int id) async {
    try {
      final response =
          await api.get(ApiRequest(url: BaseUrl.teacherById(id)));

      if (response.statusCode == 200 && response.body != null) {
        if (response.body is! Map) {
          return left(Failure(message: 'Invalid teacher details response'));
        }
        final map = Map<String, dynamic>.from(response.body as Map);
        final parsed = TeacherDetailsResponse.fromJson(map);
        return right(parsed.teacher);
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load teacher',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }
}
