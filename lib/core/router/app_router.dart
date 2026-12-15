import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/announcement/data/models/announcement_details.dart';
import 'package:uniflow/feature/announcement/presentation/models/announcement_actions.dart';
import 'package:uniflow/feature/announcement/presentation/screens/announcement_details_screen.dart';
import 'package:uniflow/feature/Auth/presentation/screens/create_account_screen.dart';
import 'package:uniflow/feature/Auth/presentation/screens/sign_up_page.dart';
import 'package:uniflow/feature/Video/presentation/pages/video_playing_page.dart';
import 'package:uniflow/feature/courses/presentation/screens/chapter_details.dart';
import 'package:uniflow/feature/courses/presentation/screens/course_datails.dart';
import 'package:uniflow/feature/courses/presentation/screens/courses_screen.dart';
import 'package:uniflow/feature/courses/presentation/screens/quiz_screen.dart';
import 'package:uniflow/feature/courses/presentation/screens/quiz_screen_args.dart';
import 'package:uniflow/feature/home/presentation/screen/main_screen.dart';
import 'package:uniflow/feature/planner/presentation/screens/planner_screen.dart';
import 'package:uniflow/feature/profile/presentation/screen/profile_page.dart';
import 'package:uniflow/feature/splash/presentation/screens/splash_screen.dart';
import 'package:uniflow/feature/teacher/presentation/screens/teacher_details.dart';
import 'package:uniflow/feature/teacher/presentation/screens/teachers_screen.dart';

GoRouter buildRouter(AppCubit appCubit) => GoRouter(
  initialLocation: AppRoutes.splash,
  // عند أي تغيير في AppCubit (تحميل/حفظ/تسجيل خروج) يعيد الراوتر تقييم التوجيه
  refreshListenable: appCubit.stream.toListenable(),
  redirect: (context, state) {
    final app = context.read<AppCubit>();
    final onSplash = state.matchedLocation == AppRoutes.splash;
    // لم تكتمل قراءة التخزين بعد: نبقى على شاشة التحميل (تجنّباً لوميض صفحة الدخول)
    if (!app.state.isInitialized) return onSplash ? null : AppRoutes.splash;
    // اكتمل التحميل: من شاشة التحميل نوجّه حسب وجود جلسة محفوظة
    if (onSplash) {
      return app.state.isLoggedIn ? AppRoutes.home : AppRoutes.login;
    }
    final onAuthScreen =
        state.matchedLocation == AppRoutes.login ||
        state.matchedLocation == AppRoutes.createAccount;
    // مستخدم مسجّل دخوله يفتح شاشة الدخول/إنشاء الحساب ← نرسله للرئيسية.
    // ملاحظة: وضع الضيف (بدون توكن) مسموح له بتصفّح بقية الصفحات،
    // لذلك لا نعيد توجيه غير المسجّلين قسراً إلى شاشة الدخول.
    if (app.state.isLoggedIn && onAuthScreen) return AppRoutes.home;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: AppRoutes.createAccount,
      name: 'create-account',
      builder: (context, state) => const CreateAccountScreen(),
    ),
    GoRoute(
      path: AppRoutes.courses,
      name: 'courses',
      builder: (context, state) => const CoursesScreen(),
    ),
    GoRoute(
      path: AppRoutes.courseDetails,
      name: 'course-details',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return CourseDatailScreen(courseId: id);
      },
    ),
    GoRoute(
      path: AppRoutes.teachers,
      name: 'teachers',
      builder: (context, state) => const TeachersScreen(),
    ),
    GoRoute(
      path: AppRoutes.teacherDetails,
      name: 'teacher-details',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return TeacherProfileScreen(teacherId: id);
      },
    ),
    GoRoute(
      path: AppRoutes.quiz,
      name: 'quiz',
      builder: (context, state) {
        final extra = state.extra;
        final args = extra is QuizScreenArgs
            ? extra
            : const QuizScreenArgs(studentId: 's1', numQuestions: 5);
        return QuizScreen(args: args);
      },
    ),
    GoRoute(
      path: AppRoutes.planner,
      name: 'planner',
      builder: (context, state) => PlannerScreen(onBack: () => context.pop()),
    ),
    GoRoute(
      path: AppRoutes.announcementDetails,
      name: 'announcement-details',
      builder: (context, state) {
        final extra = state.extra;
        if (extra is! AnnouncementDetails) {
          return const Scaffold(body: Center(child: Text('Announcement not found')));
        }
        return AnnouncementDetailsScreen(
          announcement: extra,
          actions: AnnouncementActions(onBack: () => context.pop()),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.profile,
      name: 'profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: AppRoutes.videoPlayer,
      name: 'video-player',
      builder: (context, state) {
        final extra = state.extra;
        final args = extra is VideoPlayArgs
            ? extra
            : const VideoPlayArgs(title: 'Video', url: '');
        return VideoPlayingPage(args: args);
      },
    ),
    GoRoute(
      path: AppRoutes.chapterDetails,
      name: 'chapter-details',
      builder: (context, state) {
        final courseId =
            int.tryParse(state.pathParameters['courseId'] ?? '') ?? 0;
        final chapterId =
            int.tryParse(state.pathParameters['chapterId'] ?? '') ?? 0;
        final courseTitle = state.extra is String ? state.extra as String : null;
        return ChapterOverviewScreen(
          courseId: courseId,
          chapterId: chapterId,
          courseTitle: courseTitle,
        );
      },
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Route not found: ${state.uri}'))),
);

extension on Stream {
  Listenable toListenable() => _StreamListenable(this);
}

/// يحوّل stream الـ Cubit إلى Listenable حتى يعرف go_router متى يعيد فحص redirect.
class _StreamListenable extends ChangeNotifier {
  _StreamListenable(Stream stream) {
    stream.asBroadcastStream().listen((_) => notifyListeners());
  }
}
