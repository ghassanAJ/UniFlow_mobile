import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';

part 'course.freezed.dart';
part 'course.g.dart';

/// موديل عرض بطاقة الكورس في الـ UI (Freezed + fromJson/toJson).
@freezed
abstract class Course with _$Course {
  const factory Course({
    required String id,
    required String title,
    required String university,
    required String imageUrl,
    required String enrolledLabel,
    required String department,
    required String term,
    required double rating,
    required num tuitionFee,
    @Default('S.P') String currency,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);

  /// يحوّل استجابة الـ API (Freezed [CourseModel]) إلى موديل العرض.
  factory Course.fromModel(CourseModel model) {
    final collegeName = model.specialization?.college?.name.trim() ?? '';
    final specName = model.specialization?.name.trim() ?? '';
    final image = BaseUrl.resolveMediaUrl(model.imageUrl);
    final status = model.status?.trim() ?? '';
    final type = model.type?.trim() ?? '';

    return Course(
      id: model.id.toString(),
      title: model.title.trim().isEmpty ? 'Course' : model.title.trim(),
      university: collegeName.isNotEmpty ? collegeName : 'UniFlow',
      imageUrl: image.isNotEmpty
          ? image
          : 'https://placehold.co/800x450?text=Course',
      enrolledLabel: model.enrolled == true
          ? 'Enrolled'
          : (status.isNotEmpty ? status : 'Available'),
      department: specName.isNotEmpty ? specName : 'General',
      term: type.isNotEmpty ? type : 'Course',
      rating: model.averageRating ?? 0,
      tuitionFee: 0,
    );
  }

  /// من عنصر داخل `courses` مباشرة عبر Freezed [CourseModel.fromJson].
  factory Course.fromApiJson(Map<String, dynamic> json) =>
      Course.fromModel(CourseModel.fromJson(json));
}
