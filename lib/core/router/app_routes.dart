abstract final class AppRoutes {
  static const splash = '/splash';
  static const home = '/';
  static const login = '/login';
  static const createAccount = '/create-account';
  static const courses = '/courses';
  static const courseDetails = '/courses/details/:id';
  static const teachers = '/teachers';
  static const teacherDetails = '/teachers/details/:id';
  static const quiz = '/quiz';
  static const videoPlayer = '/video';
  static const chapterDetails = '/courses/:courseId/chapters/:chapterId';

  static String chapterDetailsPath(int courseId, int chapterId) =>
      '/courses/$courseId/chapters/$chapterId';
  static const announcementDetails = '/announcements/details';
  static const profile = '/profile';
  static const planner = '/planner';
}
