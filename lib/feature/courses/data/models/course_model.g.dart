// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseChapterVideoModel _$CourseChapterVideoModelFromJson(
  Map<String, dynamic> json,
) => _CourseChapterVideoModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String?,
  url: json['url'] as String?,
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$CourseChapterVideoModelToJson(
  _CourseChapterVideoModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'url': instance.url,
  'duration_minutes': instance.durationMinutes,
};

_CourseChapterFileModel _$CourseChapterFileModelFromJson(
  Map<String, dynamic> json,
) => _CourseChapterFileModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  type: json['type'] as String?,
  url: json['url'] as String?,
);

Map<String, dynamic> _$CourseChapterFileModelToJson(
  _CourseChapterFileModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'url': instance.url,
};

_CourseChapterQuizModel _$CourseChapterQuizModelFromJson(
  Map<String, dynamic> json,
) => _CourseChapterQuizModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  fullMark: (json['full_mark'] as num?)?.toInt(),
  questionsCount: (json['questions_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$CourseChapterQuizModelToJson(
  _CourseChapterQuizModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'duration_minutes': instance.durationMinutes,
  'full_mark': instance.fullMark,
  'questions_count': instance.questionsCount,
};

_CourseTeacherModel _$CourseTeacherModelFromJson(Map<String, dynamic> json) =>
    _CourseTeacherModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      photo: json['photo'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      universityId: json['university_id'] as String?,
      role: json['role'] as String?,
      coursesCount: (json['courses_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CourseTeacherModelToJson(_CourseTeacherModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'photo': instance.photo,
      'email': instance.email,
      'phone': instance.phone,
      'university_id': instance.universityId,
      'role': instance.role,
      'courses_count': instance.coursesCount,
    };

_CourseCollegeModel _$CourseCollegeModelFromJson(Map<String, dynamic> json) =>
    _CourseCollegeModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$CourseCollegeModelToJson(_CourseCollegeModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};
