import 'package:dartz/dartz.dart';
import 'package:uniflow/core/error/failure.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/api_request.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/courses/data/models/chapter_model_response.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';
import 'package:uniflow/feature/courses/data/source/remote/chapters_remote_data_source.dart';

class ChaptersRemoteDataSourceImpl implements ChaptersRemoteDataSource {
  ChaptersRemoteDataSourceImpl({required this.api});

  final API api;

  @override
  Future<Either<Failure, List<ChapterModelResponse>>> getChapters(
    int courseId,
  ) async {
    try {
      final response = await api.get(
        ApiRequest(url: BaseUrl.courseChapters(courseId)),
      );

      if (response.statusCode == 200 && response.body != null) {
        final map = asJsonMap(response.body);
        if (map == null) {
          return left(Failure(message: 'Invalid chapters response'));
        }
        final parsed = ChaptersListResponse.fromJson(map);
        return right(parsed.chapters);
      }

      return left(
        Failure(
          statusCode: response.statusCode,
          message: 'Failed to load chapters',
        ),
      );
    } catch (e) {
      return left(Failure.handleError(e));
    }
  }
}
