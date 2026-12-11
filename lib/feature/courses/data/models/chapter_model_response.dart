import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';

part 'chapter_model_response.freezed.dart';
part 'chapter_model_response.g.dart';

@freezed
abstract class ChaptersListResponse with _$ChaptersListResponse {
  const factory ChaptersListResponse({
    @Default([]) List<ChapterModelResponse> chapters,
  }) = _ChaptersListResponse;

  factory ChaptersListResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['chapters'];
    if (raw is! List) return const ChaptersListResponse();
    final chapters = <ChapterModelResponse>[];
    for (final item in raw) {
      final map = asJsonMap(item);
      if (map == null) continue;
      try {
        chapters.add(ChapterModelResponse.fromJson(map));
      } catch (_) {}
    }
    return ChaptersListResponse(chapters: chapters);
  }
}

@freezed
abstract class ChapterModelResponse with _$ChapterModelResponse {
  const factory ChapterModelResponse({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'sort_order') int? sortOrder,
    @Default([]) List<ChapterVideoModel> videos,
    @Default([]) List<ChapterFileModel> files,
    ChapterQuizModel? quiz,
  }) = _ChapterModelResponse;

  factory ChapterModelResponse.fromJson(Map<String, dynamic> json) {
    final quizMap = asJsonMap(json['quiz']);
    return ChapterModelResponse(
      id: asJsonInt(json['id']) ?? 0,
      title: asJsonString(json['title']) ?? '',
      description: asJsonString(json['description']),
      sortOrder: asJsonInt(json['sort_order']),
      videos: _parseVideos(json['videos']),
      files: _parseFiles(json['files']),
      quiz: quizMap == null ? null : ChapterQuizModel.fromJson(quizMap),
    );
  }
}

@freezed
abstract class ChapterVideoModel with _$ChapterVideoModel {
  const factory ChapterVideoModel({
    required int id,
    String? title,
    String? url,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
  }) = _ChapterVideoModel;

  factory ChapterVideoModel.fromJson(Map<String, dynamic> json) =>
      ChapterVideoModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']),
        url: asJsonString(json['url']),
        durationMinutes: asJsonInt(json['duration_minutes']),
      );
}

@freezed
abstract class ChapterFileModel with _$ChapterFileModel {
  const factory ChapterFileModel({
    required int id,
    required String title,
    String? type,
    String? url,
  }) = _ChapterFileModel;

  factory ChapterFileModel.fromJson(Map<String, dynamic> json) =>
      ChapterFileModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']) ?? '',
        type: asJsonString(json['type']),
        url: asJsonString(json['url']),
      );
}

@freezed
abstract class ChapterQuizModel with _$ChapterQuizModel {
  const factory ChapterQuizModel({
    required int id,
    required String title,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    @JsonKey(name: 'full_mark') int? fullMark,
    @JsonKey(name: 'questions_count') int? questionsCount,
  }) = _ChapterQuizModel;

  factory ChapterQuizModel.fromJson(Map<String, dynamic> json) =>
      ChapterQuizModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']) ?? '',
        durationMinutes: asJsonInt(json['duration_minutes']),
        fullMark: asJsonInt(json['full_mark']),
        questionsCount: asJsonInt(json['questions_count']),
      );
}

List<ChapterVideoModel> _parseVideos(dynamic raw) {
  if (raw is! List) return const [];
  final out = <ChapterVideoModel>[];
  for (final item in raw) {
    final map = asJsonMap(item);
    if (map == null) continue;
    try {
      out.add(ChapterVideoModel.fromJson(map));
    } catch (_) {}
  }
  return out;
}

List<ChapterFileModel> _parseFiles(dynamic raw) {
  if (raw is! List) return const [];
  final out = <ChapterFileModel>[];
  for (final item in raw) {
    final map = asJsonMap(item);
    if (map == null) continue;
    try {
      out.add(ChapterFileModel.fromJson(map));
    } catch (_) {}
  }
  return out;
}
