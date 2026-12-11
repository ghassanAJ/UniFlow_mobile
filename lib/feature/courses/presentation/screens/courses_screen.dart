import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:uniflow/feature/courses/data/models/course.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/courses_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/courses_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/category_chips.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_card.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_app_bar.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_list_skeleton.dart';
import 'package:uniflow/feature/courses/presentation/widget/section_header.dart';
import 'package:uniflow/feature/courses/presentation/widget/session_filter_bar.dart';

/// قائمة الكورسات — UniFlow BE عبر [API] + Dio + الحالات الأربعة.
class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CoursesCubit(di<CoursesRemoteDataSource>())..getCourses(),
      child: const _CoursesView(),
    );
  }
}

class _CoursesView extends StatelessWidget {
  const _CoursesView();

  static const _categories = [
    'Architecture',
    'Civil Engineering',
    'Electrical Engineering',
    'Mechanical Engineering',
    'Electronics & Communication',
    'Information Technology',
    'Interior Design',
    'Pharmaceutical',
    'Dentistry',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: CoursesAppBar(
        onSearch: () {},
        onFilter: () {},
        onProfile: () {},
      ),
      body: BlocBuilder<CoursesCubit, CoursesState>(
        builder: (context, state) {
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () => context.read<CoursesCubit>().getCourses(),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: SessionFilterBar(
                          time: '10:00',
                          sessionLabel: 'Morning Session',
                          activeFilters: 0,
                        ),
                      ),
                      const SizedBox(height: 12),
                      CategoryChips(
                        categories: _categories,
                        selectedIndex: state.selectedCategory,
                        onSelected: (i) =>
                            context.read<CoursesCubit>().selectCategory(i),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: SectionHeader(
                          title:
                              'Showing ${state.courses.length} Featured Courses',
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
                switch (state.status) {
                  CoursesStatus.initial || CoursesStatus.loading =>
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: CoursesListSkeleton(),
                    ),
                  CoursesStatus.failure => SliverFillRemaining(
                      hasScrollBody: false,
                      child: _CoursesError(
                        message: state.error ?? 'Failed to load courses',
                        onRetry: () =>
                            context.read<CoursesCubit>().getCourses(),
                      ),
                    ),
                  CoursesStatus.success when state.courses.isEmpty =>
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'No courses found',
                          style: AppTextStyles.s14w400.copyWith(
                            color: AppColors.textGrey,
                          ),
                        ),
                      ),
                    ),
                  CoursesStatus.success => SliverPadding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 124),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, i) {
                            final apiCourse = state.courses[i];
                            final course = Course.fromModel(apiCourse);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: CourseCard(
                                course: course,
                                isBookmarked: state.bookmarked
                                    .contains(course.id),
                                onBookmark: () => context
                                    .read<CoursesCubit>()
                                    .toggleBookmark(course.id),
                                onEnroll: () {},
                                onTap: () => context.push(
                                  '/courses/details/${apiCourse.id}',
                                ),
                              ),
                            );
                          },
                          childCount: state.courses.length,
                        ),
                      ),
                    ),
                },
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CoursesError extends StatelessWidget {
  const _CoursesError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.s14w400.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: onRetry,
              child: Text(
                'Try again',
                style: AppTextStyles.s14w600.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
