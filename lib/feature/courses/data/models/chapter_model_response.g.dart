// GENERATED CODE - DO NOT MODIFY BY HAND
// (custom fromJson lives in chapter_model_response.dart)

part of 'chapter_model_response.dart';

Map<String, dynamic> _$ChaptersListResponseToJson(
  _ChaptersListResponse instance,
) => <String, dynamic>{
  'chapters': instance.chapters.map((e) => e.toJson()).toList(),
};

Map<String, dynamic> _$ChapterModelResponseToJson(
  _ChapterModelResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'sort_order': instance.sortOrder,
  'videos': instance.videos.map((e) => e.toJson()).toList(),
  'files': instance.files.map((e) => e.toJson()).toList(),
  'quiz': instance.quiz?.toJson(),
};

Map<String, dynamic> _$ChapterVideoModelToJson(_ChapterVideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'url': instance.url,
      'duration_minutes': instance.durationMinutes,
    };

Map<String, dynamic> _$ChapterFileModelToJson(_ChapterFileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'url': instance.url,
    };

Map<String, dynamic> _$ChapterQuizModelToJson(_ChapterQuizModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'duration_minutes': instance.durationMinutes,
      'full_mark': instance.fullMark,
      'questions_count': instance.questionsCount,
    };
