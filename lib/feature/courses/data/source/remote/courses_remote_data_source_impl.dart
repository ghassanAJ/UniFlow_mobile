import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';

class CoursesRemoteDataSourceImpl implements CoursesRemoteDataSource {
  CoursesRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, CoursesListResponse>> getCourses() async {
    try {
      final response = await api.get(ApiRequest(url: BaseUrl.courses));

      if (response.statusCode == 200 && response.body != null) {
        final map = asJsonMap(response.body);
        if (map != null) {
          return right(CoursesListResponse.fromJson(map));
        }
        return left(Failure(message: 'Invalid courses response'));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load courses',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }

  @override
  Future<Either<Failure, CourseDetailsResponse>> getCourseById(int id) async {
    try {
      final response = await api.get(ApiRequest(url: BaseUrl.courseById(id)));

      if (response.statusCode == 200 && response.body != null) {
        print(response.body.toString());
        final map = asJsonMap(response.body);
        if (map != null) {
          final courseMap = asJsonMap(map['course']);
          log(courseMap.toString());
          // var data = CourseDetailsResponse.fromJson(response.body);

          if (courseMap == null) {
            return left(Failure(message: 'Invalid course details response'));
          }

          return right(
            CourseDetailsResponse(course: CourseModel.fromJson(courseMap)),
          );
        }
        return left(Failure(message: 'Invalid course details response'));
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load course',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }

  @override
  Future<Either<Failure, CoursesChaptersResponse>> getCourseChapters(
    int id,
  ) async {
    try {
      final response = await api.get(
        ApiRequest(url: BaseUrl.courseChapters(id)),
      );

      if (response.statusCode == 200 && response.body != null) {
        final map = asJsonMap(response.body);
        if (map == null) {
          return left(Failure(message: 'Invalid chapters response'));
        }

        final parsed = CoursesChaptersResponse.fromJson(map);
        log(
          'parsed chapters=${parsed.chapters.length} for course #$id',
          name: 'CoursesRemote',
        );
        return right(parsed);
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load chapters',
        ),
      );
    } catch (e, st) {
      log('chapters parse/load error: $e\n$st', name: 'CoursesRemote');
      return left(Failure.handleError(e));
    }
  }
}
