import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_model_response.freezed.dart';
part 'teacher_model_response.g.dart';

@freezed
abstract class TeachersListResponse with _$TeachersListResponse {
  const factory TeachersListResponse({
    @Default([]) List<TeacherModelResponse> teachers,
  }) = _TeachersListResponse;

  factory TeachersListResponse.fromJson(Map<String, dynamic> json) =>
      _$TeachersListResponseFromJson(json);
}

@freezed
abstract class TeacherDetailsResponse with _$TeacherDetailsResponse {
  const factory TeacherDetailsResponse({
    required TeacherModelResponse teacher,
  }) = _TeacherDetailsResponse;

  factory TeacherDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherDetailsResponseFromJson(json);
}

@freezed
abstract class TeacherModelResponse with _$TeacherModelResponse {
  const factory TeacherModelResponse({
    required int id,
    required String name,
    String? photo,
    String? email,
    String? phone,
    @JsonKey(name: 'university_id') String? universityId,
    String? role,
    @JsonKey(name: 'courses_count') int? coursesCount,
    @Default([]) List<TeacherCourseSummary> courses,
  }) = _TeacherModelResponse;

  factory TeacherModelResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherModelResponseFromJson(json);
}

@freezed
abstract class TeacherCourseSummary with _$TeacherCourseSummary {
  const factory TeacherCourseSummary({
    required int id,
    required String title,
    String? status,
    String? type,
    TeacherCourseSpecialization? specialization,
  }) = _TeacherCourseSummary;

  factory TeacherCourseSummary.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseSummaryFromJson(json);
}

@freezed
abstract class TeacherCourseSpecialization with _$TeacherCourseSpecialization {
  const factory TeacherCourseSpecialization({
    required int id,
    required String name,
  }) = _TeacherCourseSpecialization;

  factory TeacherCourseSpecialization.fromJson(Map<String, dynamic> json) =>
      _$TeacherCourseSpecializationFromJson(json);
}
