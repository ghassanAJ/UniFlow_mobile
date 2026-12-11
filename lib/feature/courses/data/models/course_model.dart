import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/feature/courses/data/models/course_json.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

@freezed
abstract class CoursesListResponse with _$CoursesListResponse {
  const factory CoursesListResponse({
    @Default([]) List<CourseModel> courses,
  }) = _CoursesListResponse;

  factory CoursesListResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['courses'];
    if (raw is! List) {
      return const CoursesListResponse();
    }
    final courses = <CourseModel>[];
    for (final item in raw) {
      final map = asJsonMap(item);
      if (map == null) continue;
      try {
        courses.add(CourseModel.fromJson(map));
      } catch (_) {}
    }
    return CoursesListResponse(courses: courses);
  }
}

@freezed
abstract class CourseDetailsResponse with _$CourseDetailsResponse {
  const factory CourseDetailsResponse({
    required CourseModel course,
  }) = _CourseDetailsResponse;

  factory CourseDetailsResponse.fromJson(Map<String, dynamic> json) {
    final courseMap = asJsonMap(json['course']);
    if (courseMap == null) {
      throw FormatException('Missing course object in details response');
    }
    return CourseDetailsResponse(course: CourseModel.fromJson(courseMap));
  }
}

@freezed
abstract class CoursesChaptersResponse with _$CoursesChaptersResponse {
  const factory CoursesChaptersResponse({
    @Default([]) List<CourseChapterModel> chapters,
  }) = _CoursesChaptersResponse;

  factory CoursesChaptersResponse.fromJson(Map<String, dynamic> json) {
    if (json['chapters'] != null) {
      return CoursesChaptersResponse(chapters: parseChapterList(json['chapters']));
    }
    final data = json['data'];
    final dataMap = asJsonMap(data);
    if (dataMap != null && dataMap['chapters'] != null) {
      return CoursesChaptersResponse(
        chapters: parseChapterList(dataMap['chapters']),
      );
    }
    if (data is List) {
      return CoursesChaptersResponse(chapters: parseChapterList(data));
    }
    return CoursesChaptersResponse(chapters: parseChapterList(json['chapters']));
  }
}

List<CourseChapterModel> parseChapterList(dynamic raw) {
  if (raw is! List) return const [];
  final chapters = <CourseChapterModel>[];
  for (final item in raw) {
    final map = asJsonMap(item);
    if (map == null) continue;
    try {
      chapters.add(CourseChapterModel.fromJson(map));
    } catch (_) {
      // نتخطى عنصر تالف بدل ما نفشّل كل القائمة
    }
  }
  return chapters;
}

@freezed
abstract class CourseModel with _$CourseModel {
  const factory CourseModel({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'image_url') String? imageUrl,
    String? status,
    String? type,
    @JsonKey(name: 'average_rating') double? averageRating,
    CourseTeacherModel? teacher,
    CourseSpecializationModel? specialization,
    bool? enrolled,
    @Default([]) List<CourseChapterModel> chapters,
  }) = _CourseModel;

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final teacherMap = asJsonMap(json['teacher']);
    final specMap = asJsonMap(json['specialization']);
    return CourseModel(
      id: asJsonInt(json['id']) ?? 0,
      title: asJsonString(json['title']) ?? '',
      description: asJsonString(json['description']),
      imageUrl: asJsonString(json['image_url']),
      status: asJsonString(json['status']),
      type: asJsonString(json['type']),
      averageRating: asJsonDouble(json['average_rating']),
      teacher: teacherMap == null
          ? null
          : CourseTeacherModel.fromJson(teacherMap),
      specialization: specMap == null
          ? null
          : CourseSpecializationModel.fromJson(specMap),
      enrolled: json['enrolled'] is bool ? json['enrolled'] as bool : null,
      chapters: parseChapterList(json['chapters']),
    );
  }
}

@freezed
abstract class CourseChapterModel with _$CourseChapterModel {
  const factory CourseChapterModel({
    required int id,
    required String title,
    String? description,
    @JsonKey(name: 'sort_order') int? sortOrder,
    @Default([]) List<CourseChapterVideoModel> videos,
    @Default([]) List<CourseChapterFileModel> files,
    CourseChapterQuizModel? quiz,
  }) = _CourseChapterModel;

  factory CourseChapterModel.fromJson(Map<String, dynamic> json) {
    final quizMap = asJsonMap(json['quiz']);
    return CourseChapterModel(
      id: asJsonInt(json['id']) ?? 0,
      title: asJsonString(json['title']) ?? '',
      description: asJsonString(json['description']),
      sortOrder: asJsonInt(json['sort_order']),
      videos: _parseVideos(json['videos']),
      files: _parseFiles(json['files']),
      quiz: quizMap == null ? null : CourseChapterQuizModel.fromJson(quizMap),
    );
  }
}

List<CourseChapterVideoModel> _parseVideos(dynamic raw) {
  if (raw is! List) return const [];
  final out = <CourseChapterVideoModel>[];
  for (final item in raw) {
    final map = asJsonMap(item);
    if (map == null) continue;
    try {
      out.add(CourseChapterVideoModel.fromJson(map));
    } catch (_) {}
  }
  return out;
}

List<CourseChapterFileModel> _parseFiles(dynamic raw) {
  if (raw is! List) return const [];
  final out = <CourseChapterFileModel>[];
  for (final item in raw) {
    final map = asJsonMap(item);
    if (map == null) continue;
    try {
      out.add(CourseChapterFileModel.fromJson(map));
    } catch (_) {}
  }
  return out;
}

@freezed
abstract class CourseChapterVideoModel with _$CourseChapterVideoModel {
  const factory CourseChapterVideoModel({
    required int id,
    String? title,
    String? url,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
  }) = _CourseChapterVideoModel;

  factory CourseChapterVideoModel.fromJson(Map<String, dynamic> json) =>
      CourseChapterVideoModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']),
        url: asJsonString(json['url']),
        durationMinutes: asJsonInt(json['duration_minutes']),
      );
}

@freezed
abstract class CourseChapterFileModel with _$CourseChapterFileModel {
  const factory CourseChapterFileModel({
    required int id,
    required String title,
    String? type,
    String? url,
  }) = _CourseChapterFileModel;

  factory CourseChapterFileModel.fromJson(Map<String, dynamic> json) =>
      CourseChapterFileModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']) ?? '',
        type: asJsonString(json['type']),
        url: asJsonString(json['url']),
      );
}

@freezed
abstract class CourseChapterQuizModel with _$CourseChapterQuizModel {
  const factory CourseChapterQuizModel({
    required int id,
    required String title,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    @JsonKey(name: 'full_mark') int? fullMark,
    @JsonKey(name: 'questions_count') int? questionsCount,
  }) = _CourseChapterQuizModel;

  factory CourseChapterQuizModel.fromJson(Map<String, dynamic> json) =>
      CourseChapterQuizModel(
        id: asJsonInt(json['id']) ?? 0,
        title: asJsonString(json['title']) ?? '',
        durationMinutes: asJsonInt(json['duration_minutes']),
        fullMark: asJsonInt(json['full_mark']),
        questionsCount: asJsonInt(json['questions_count']),
      );
}

@freezed
abstract class CourseTeacherModel with _$CourseTeacherModel {
  const factory CourseTeacherModel({
    required int id,
    required String name,
    String? photo,
    String? email,
    String? phone,
    @JsonKey(name: 'university_id') String? universityId,
    String? role,
    @JsonKey(name: 'courses_count') int? coursesCount,
  }) = _CourseTeacherModel;

  factory CourseTeacherModel.fromJson(Map<String, dynamic> json) =>
      CourseTeacherModel(
        id: asJsonInt(json['id']) ?? 0,
        name: asJsonString(json['name']) ?? '',
        photo: asJsonString(json['photo']),
        email: asJsonString(json['email']),
        phone: asJsonString(json['phone']),
        universityId: asJsonString(json['university_id']),
        role: asJsonString(json['role']),
        coursesCount: asJsonInt(json['courses_count']),
      );
}

@freezed
abstract class CourseSpecializationModel with _$CourseSpecializationModel {
  const factory CourseSpecializationModel({
    required int id,
    required String name,
    CourseCollegeModel? college,
  }) = _CourseSpecializationModel;

  factory CourseSpecializationModel.fromJson(Map<String, dynamic> json) {
    final collegeMap = asJsonMap(json['college']);
    return CourseSpecializationModel(
      id: asJsonInt(json['id']) ?? 0,
      name: asJsonString(json['name']) ?? '',
      college: collegeMap == null
          ? null
          : CourseCollegeModel.fromJson(collegeMap),
    );
  }
}

@freezed
abstract class CourseCollegeModel with _$CourseCollegeModel {
  const factory CourseCollegeModel({
    required int id,
    required String name,
  }) = _CourseCollegeModel;

  factory CourseCollegeModel.fromJson(Map<String, dynamic> json) =>
      CourseCollegeModel(
        id: asJsonInt(json['id']) ?? 0,
        name: asJsonString(json['name']) ?? '',
      );
}
