import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';
import 'package:uniflow/feature/home/data/model/models.dart';

extension HomeCourseMapper on CourseModel {
  /// يحول كورس الـ API لموديل بطاقة الـ Home.
  Course toHomeCourse() {
    final image = BaseUrl.resolveMediaUrl(imageUrl);
    final category = specialization?.name.trim().isNotEmpty == true
        ? specialization!.name.trim().toUpperCase()
        : (type?.trim().isNotEmpty == true
            ? type!.trim().toUpperCase()
            : 'COURSE');
    final faculty = specialization?.college?.name.trim().isNotEmpty == true
        ? specialization!.college!.name.trim()
        : (teacher?.name.trim().isNotEmpty == true
            ? teacher!.name.trim()
            : 'UniFlow');
    final price = enrolled == true
        ? 'Enrolled'
        : (status?.trim().isNotEmpty == true ? status!.trim() : 'Available');

    return Course(
      id: id,
      title: title.trim().isEmpty ? 'Course' : title.trim(),
      category: category,
      faculty: faculty,
      imageUrl: image.isNotEmpty
          ? image
          : 'https://placehold.co/800x450?text=Course',
      price: price,
      rating: averageRating ?? 0,
    );
  }
}
