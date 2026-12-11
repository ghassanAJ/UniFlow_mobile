// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeachersListResponse _$TeachersListResponseFromJson(
  Map<String, dynamic> json,
) => _TeachersListResponse(
  teachers: (json['teachers'] as List<dynamic>?)
          ?.map(
            (e) => TeacherModelResponse.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$TeachersListResponseToJson(
  _TeachersListResponse instance,
) => <String, dynamic>{
  'teachers': instance.teachers.map((e) => e.toJson()).toList(),
};

_TeacherDetailsResponse _$TeacherDetailsResponseFromJson(
  Map<String, dynamic> json,
) => _TeacherDetailsResponse(
  teacher: TeacherModelResponse.fromJson(
    Map<String, dynamic>.from(json['teacher'] as Map),
  ),
);

Map<String, dynamic> _$TeacherDetailsResponseToJson(
  _TeacherDetailsResponse instance,
) => <String, dynamic>{
  'teacher': instance.teacher.toJson(),
};

_TeacherModelResponse _$TeacherModelResponseFromJson(
  Map<String, dynamic> json,
) => _TeacherModelResponse(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  photo: json['photo'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  universityId: json['university_id'] as String?,
  role: json['role'] as String?,
  coursesCount: (json['courses_count'] as num?)?.toInt(),
  courses: (json['courses'] as List<dynamic>?)
          ?.map(
            (e) => TeacherCourseSummary.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$TeacherModelResponseToJson(
  _TeacherModelResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'photo': instance.photo,
  'email': instance.email,
  'phone': instance.phone,
  'university_id': instance.universityId,
  'role': instance.role,
  'courses_count': instance.coursesCount,
  'courses': instance.courses.map((e) => e.toJson()).toList(),
};

_TeacherCourseSummary _$TeacherCourseSummaryFromJson(
  Map<String, dynamic> json,
) => _TeacherCourseSummary(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  status: json['status'] as String?,
  type: json['type'] as String?,
  specialization: json['specialization'] == null
      ? null
      : TeacherCourseSpecialization.fromJson(
          Map<String, dynamic>.from(json['specialization'] as Map),
        ),
);

Map<String, dynamic> _$TeacherCourseSummaryToJson(
  _TeacherCourseSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'status': instance.status,
  'type': instance.type,
  'specialization': instance.specialization?.toJson(),
};

_TeacherCourseSpecialization _$TeacherCourseSpecializationFromJson(
  Map<String, dynamic> json,
) => _TeacherCourseSpecialization(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
);

Map<String, dynamic> _$TeacherCourseSpecializationToJson(
  _TeacherCourseSpecialization instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};
