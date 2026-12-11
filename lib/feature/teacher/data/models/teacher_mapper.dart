import 'package:uniflow/feature/teacher/data/models/teacher_course.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_profile.dart';

extension TeacherModelMapper on TeacherModelResponse {
  TeacherProfile toProfile() {
    final photoUrl = photo?.trim() ?? '';
    return TeacherProfile(
      name: name.trim().isEmpty ? 'Teacher' : name.trim(),
      title: (role?.trim().isNotEmpty ?? false) ? role!.trim() : 'Teacher',
      college: (universityId?.trim().isNotEmpty ?? false)
          ? 'ID $universityId'
          : 'UniFlow',
      bio: (email?.trim().isNotEmpty ?? false)
          ? email!.trim()
          : 'No bio available.',
      avatarUrl: photoUrl,
      coursesCount: coursesCount ?? courses.length,
      studentsCount: 0,
      rating: 0,
      reviewsCount: 0,
    );
  }

  List<TeacherCourse> toTeacherCourses() {
    return courses
        .map(
          (c) => TeacherCourse(
            id: c.id.toString(),
            title: c.title,
            imageUrl: 'https://placehold.co/800x450?text=Course',
            rating: 0,
            ratingCount: 0,
            tag: c.status,
            institute: c.specialization?.name ?? 'UniFlow',
            department: c.specialization?.name ?? (c.type ?? 'Course'),
            instructor: name,
            instructorCourses: coursesCount ?? courses.length,
            lectures: 0,
            tuitionFee: 0,
          ),
        )
        .toList();
  }
}
