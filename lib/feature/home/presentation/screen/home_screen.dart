import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_spacing.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/courses_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/courses_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_list_skeleton.dart';
import 'package:uniflow/feature/home/data/model/home_course_mapper.dart';
import 'package:uniflow/feature/home/data/remote/mock_data.dart';
import 'package:uniflow/feature/home/presentation/widget/common/section_header.dart';
import 'package:uniflow/feature/home/presentation/widget/home/announcement_card.dart';
import 'package:uniflow/feature/home/presentation/widget/home/category_list.dart';
import 'package:uniflow/feature/home/presentation/widget/home/continue_learning_card.dart';
import 'package:uniflow/feature/home/presentation/widget/home/course_list.dart';
import 'package:uniflow/feature/home/presentation/widget/home/home_header.dart';
import 'package:uniflow/feature/home/presentation/widget/home/promo_banner.dart';
import 'package:uniflow/feature/home/presentation/widget/home/teacher_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CoursesCubit(di<CoursesRemoteDataSource>())..getCourses(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  int _categoryIndex = 0;

  static const _pad = EdgeInsets.symmetric(horizontal: 20);
  static const _gap = SizedBox(height: 22);
  static const _smallGap = SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(
              userName: 'Maya Lin',
              avatarUrl: 'https://i.pravatar.cc/150?img=5',
            ),
            _gap,
            const Padding(
              padding: _pad,
              child: SectionHeader(
                title: 'Continue Learning',
                actionLabel: 'Resume',
              ),
            ),
            _smallGap,
            const Padding(
              padding: _pad,
              child: ContinueLearningCard(course: MockData.activeCourse),
            ),
            _gap,
            Padding(
              padding: _pad,
              child: Material(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => context.push(AppRoutes.planner),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: AppColors.primaryDark,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Study planner',
                                style: TextStyle(
                                  color: AppColors.textBlack,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Your study schedule, saved on this device',
                                style: TextStyle(
                                  color: AppColors.textGrey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.textGrey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            _gap,
            const Padding(
              padding: _pad,
              child: PromoBanner(
                tag: 'SPRING TERM 2025',
                title: 'New Semester Electives Are Now Open!',
                subtitle:
                    'Register early for studio slots and earn\naccredited laboratory credits.',
                buttonLabel: 'Explore Catalog',
              ),
            ),
            _gap,
            _smallGap,
            CategoryList(
              categories: MockData.categories,
              selectedIndex: _categoryIndex,
              onSelected: (i) => setState(() => _categoryIndex = i),
            ),
            _gap,
            Padding(
              padding: _pad,
              child: SectionHeader(
                title: 'Recommended Courses',
                subtitle: 'Curated for your academic degree',
                actionLabel: 'View All',
                onActionTap: () => context.push(AppRoutes.courses),
              ),
            ),
            _smallGap,
            const _HomeCoursesSection(),
            _gap,
            Padding(
              padding: _pad,
              child: SectionHeader(
                onActionTap: () => context.push(AppRoutes.teachers),
                title: 'Top Teachers',
                actionLabel: 'See all',
              ),
            ),
            _smallGap,
            Padding(
              padding: _pad,
              child: TeacherList(
                teachers: MockData.teachers,
                onTeacherTap: (_) => context.push(AppRoutes.teachers),
              ),
            ),
            _gap,
            const Padding(
              padding: _pad,
              child: SectionHeader(
                title: 'University Announcements',
                actionLabel: 'Latest Updates',
                actionColor: AppColors.textGrey,
              ),
            ),
            _smallGap,
            const Padding(
              padding: _pad,
              child: AnnouncementCard(announcement: MockData.announcement),
            ),
            SizedBox(height: AppSpacing.giant),
          ],
        ),
      ),
    );
  }
}

class _HomeCoursesSection extends StatelessWidget {
  const _HomeCoursesSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        return switch (state.status) {
          CoursesStatus.initial ||
          CoursesStatus.loading =>
            const HomeCoursesSkeleton(),
          CoursesStatus.failure => SizedBox(
              height: 120,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.error ?? 'Failed to load courses',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            context.read<CoursesCubit>().getCourses(),
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          CoursesStatus.success when state.courses.isEmpty => const SizedBox(
              height: 80,
              child: Center(
                child: Text(
                  'No courses yet',
                  style: TextStyle(color: AppColors.textGrey),
                ),
              ),
            ),
          CoursesStatus.success => CourseList(
              courses: state.courses.map((c) => c.toHomeCourse()).toList(),
              onCourseTap: (course) => context.push(
                '/courses/details/${course.id}',
              ),
            ),
        };
      },
    );
  }
}
