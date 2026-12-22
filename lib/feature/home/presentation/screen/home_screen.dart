import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/design/app_spacing.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/announcement/data/models/announcement_details.dart';
import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';
import 'package:uniflow/feature/announcement/data/source/remote/announecent_remote_data_source.dart';
import 'package:uniflow/feature/announcement/presentation/manager/cubit/announecement_cubit.dart';
import 'package:uniflow/feature/announcement/presentation/manager/cubit/announecement_state.dart';
import 'package:uniflow/feature/announcement/presentation/utils/announcement_format.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/courses_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/courses_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_list_skeleton.dart';
import 'package:uniflow/feature/home/data/model/home_course_mapper.dart';
import 'package:uniflow/feature/home/data/model/learning_progress.dart';
import 'package:uniflow/feature/home/data/model/models.dart';
import 'package:uniflow/feature/home/presentation/manager/learning_progress_cubit.dart';
import 'package:uniflow/feature/Video/presentation/pages/video_playing_page.dart';
import 'package:uniflow/feature/specialization/data/models/specialization_model_response.dart';
import 'package:uniflow/feature/specialization/data/source/remote/specialization_remote_data_source.dart';
import 'package:uniflow/feature/specialization/presentation/manager/cubit/specialization_cubit.dart';
import 'package:uniflow/feature/specialization/presentation/manager/cubit/specialization_state.dart';
import 'package:uniflow/feature/home/presentation/widget/common/app_card.dart';
import 'package:uniflow/feature/home/presentation/widget/common/section_header.dart';
import 'package:uniflow/feature/home/presentation/widget/home/announcement_card.dart';
import 'package:uniflow/feature/home/presentation/widget/home/category_list.dart';
import 'package:uniflow/feature/home/presentation/widget/home/continue_learning_card.dart';
import 'package:uniflow/feature/home/presentation/widget/home/course_list.dart';
import 'package:uniflow/feature/home/presentation/widget/home/home_header.dart';
import 'package:uniflow/feature/home/presentation/widget/home/promo_banner.dart';
import 'package:uniflow/feature/home/presentation/widget/common/app_avatar.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_cubit.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              CoursesCubit(di<CoursesRemoteDataSource>())..getCourses(),
        ),
        BlocProvider(
          create: (_) => TeacherCubit(
            remoteDataSource: di<TeacherRemoteDataSource>(),
          )..getTeachers(),
        ),
        BlocProvider(
          create: (_) => AnnounecementCubit(
            remoteDataSource: di<AnnounecentRemoteDataSource>(),
          )..getAnnounecementData(),
        ),
        BlocProvider(
          create: (_) => SpecializationCubit(
            remoteDataSource: di<SpecializationRemoteDataSource>(),
          )..getSpecializations(),
        ),
        BlocProvider.value(value: di<LearningProgressCubit>()),
      ],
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
            const _ContinueLearningSection(),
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
            _HomeSpecializationsBar(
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
            _HomeCoursesSection(selectedIndex: _categoryIndex),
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
            const Padding(
              padding: _pad,
              child: _HomeTeachersSection(),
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
              child: _HomeAnnouncementsSection(),
            ),
            SizedBox(height: AppSpacing.giant),
          ],
        ),
      ),
    );
  }
}

class _HomeAnnouncementsSection extends StatelessWidget {
  const _HomeAnnouncementsSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnnounecementCubit, AnnounecementState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _AnnouncementBone(),
          loading: () => const _AnnouncementBone(),
          error: (message) => _AnnouncementMessage(
            message: message,
            onRetry: () =>
                context.read<AnnounecementCubit>().getAnnounecementData(),
          ),
          success: (items) {
            if (items.isEmpty) {
              return const _AnnouncementMessage(message: 'No announcements yet');
            }
            return Column(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  AnnouncementCard(
                    announcement: _toCard(items[i]),
                    onTap: () => context.push(
                      AppRoutes.announcementDetails,
                      extra: AnnouncementDetails.fromResponse(items[i]),
                    ),
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }

  static Announcement _toCard(AnnounecementModelResponse item) {
    final published = DateTime.tryParse(item.createdAt)?.toLocal();
    return Announcement(
      tag: 'Update',
      duration: '',
      date: published == null ? '' : formatPublished(published),
      title: item.title,
      description: item.description,
      imageUrl: BaseUrl.resolveMediaUrl(item.imageUrl),
    );
  }
}

class _AnnouncementBone extends StatelessWidget {
  const _AnnouncementBone();

  @override
  Widget build(BuildContext context) {
    return const AppSkeletonizer(
      child: AnnouncementCard(
        announcement: Announcement(
          tag: 'Update',
          duration: '',
          date: 'Oct 24, 2024',
          title: 'Announcement title',
          description: 'Announcement description',
          imageUrl: '',
        ),
      ),
    );
  }
}

class _AnnouncementMessage extends StatelessWidget {
  const _AnnouncementMessage({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
        ),
        if (onRetry != null)
          TextButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    );
  }
}

class _HomeTeachersSection extends StatelessWidget {
  const _HomeTeachersSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherCubit, TeacherState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _TeachersPlaceholder(loading: true),
          loading: () => const _TeachersPlaceholder(loading: true),
          error: (message) => _TeachersPlaceholder(
            message: message,
            onRetry: () => context.read<TeacherCubit>().getTeachers(),
          ),
          success: (teachers) {
            if (teachers.isEmpty) {
              return const _TeachersPlaceholder(message: 'No teachers yet');
            }
            return SizedBox(
              height: 112,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: teachers.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final teacher = teachers[index];
                  return _TeacherTile(
                    name: teacher.name,
                    photoUrl: BaseUrl.resolveMediaUrl(teacher.photo),
                    coursesCount: teacher.coursesCount ?? teacher.courses.length,
                    onTap: () => context.push('/teachers/details/${teacher.id}'),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}

class _TeachersPlaceholder extends StatelessWidget {
  const _TeachersPlaceholder({
    this.loading = false,
    this.message,
    this.onRetry,
  });

  final bool loading;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return AppSkeletonizer(
        child: SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (_, __) => const _TeacherTile(
              name: 'Teacher',
              photoUrl: '',
              coursesCount: 0,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      height: 96,
      child: Center(
        child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message ?? 'Failed to load teachers',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13,
                    ),
                  ),
                  if (onRetry != null)
                    TextButton(onPressed: onRetry, child: const Text('Try again')),
                ],
              ),
      ),
    );
  }
}

class _TeacherTile extends StatelessWidget {
  const _TeacherTile({
    required this.name,
    required this.photoUrl,
    required this.coursesCount,
    this.onTap,
  });

  final String name;
  final String photoUrl;
  final int coursesCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            AppAvatar(
              url: photoUrl,
              radius: 28,
              borderColor: AppColors.primary,
            ),
            const SizedBox(height: 6),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            Text(
              '$coursesCount Courses',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeSpecializationsBar extends StatelessWidget {
  const _HomeSpecializationsBar({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SpecializationCubit, SpecializationState>(
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const _SpecializationChipsSkeleton(),
          loading: () => const _SpecializationChipsSkeleton(),
          error: (_) => CategoryList(
            categories: const [
              CategoryItem(label: 'All', icon: Icons.apps_rounded),
            ],
            selectedIndex: 0,
            onSelected: (_) => onSelected(0),
          ),
          success: (items) {
            final categories = [
              const CategoryItem(label: 'All', icon: Icons.apps_rounded),
              ...items.map(
                (item) => CategoryItem(
                  label: item.name.isEmpty ? 'Specialization' : item.name,
                  icon: Icons.school_outlined,
                ),
              ),
            ];
            final index = selectedIndex.clamp(0, categories.length - 1);
            return CategoryList(
              categories: categories,
              selectedIndex: index,
              onSelected: onSelected,
            );
          },
          orElse: () => const _SpecializationChipsSkeleton(),
        );
      },
    );
  }
}

class _SpecializationChipsSkeleton extends StatelessWidget {
  const _SpecializationChipsSkeleton();

  @override
  Widget build(BuildContext context) {
    return AppSkeletonizer(
      child: CategoryList(
        categories: const [
          CategoryItem(label: 'All', icon: Icons.apps_rounded),
          CategoryItem(label: 'Specialization', icon: Icons.school_outlined),
          CategoryItem(label: 'Specialization', icon: Icons.school_outlined),
          CategoryItem(label: 'Specialization', icon: Icons.school_outlined),
        ],
        selectedIndex: 0,
        onSelected: (_) {},
      ),
    );
  }
}

class _HomeCoursesSection extends StatelessWidget {
  const _HomeCoursesSection({required this.selectedIndex});

  final int selectedIndex;

  List<CourseModel> _visibleCourses(
    List<CourseModel> courses,
    List<SpecializationModelResponse> specializations,
  ) {
    if (selectedIndex <= 0 || selectedIndex > specializations.length) {
      return courses;
    }
    final specId = specializations[selectedIndex - 1].id;
    return courses
        .where((course) => course.specialization?.id == specId)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final specializations = context.watch<SpecializationCubit>().state.maybeWhen(
      success: (data) => data,
      orElse: () => const <SpecializationModelResponse>[],
    );

    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        final visible = state.status == CoursesStatus.success
            ? _visibleCourses(state.courses, specializations)
            : state.courses;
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
          CoursesStatus.success when visible.isEmpty => const SizedBox(
              height: 80,
              child: Center(
                child: Text(
                  'No courses yet',
                  style: TextStyle(color: AppColors.textGrey),
                ),
              ),
            ),
          CoursesStatus.success => CourseList(
              courses: visible.map((c) => c.toHomeCourse()).toList(),
              onCourseTap: (course) => context.push(
                '/courses/details/${course.id}',
              ),
            ),
        };
      },
    );
  }
}

class _ContinueLearningSection extends StatelessWidget {
  const _ContinueLearningSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LearningProgressCubit, LearningProgress?>(
      builder: (context, progress) {
        void resume() {
          if (progress == null || progress.videoUrl.trim().isEmpty) return;
          final start = progress.fraction >= 0.95
              ? Duration.zero
              : Duration(milliseconds: progress.positionMs);
          context.push(
            AppRoutes.videoPlayer,
            extra: VideoPlayArgs(
              title: progress.videoTitle,
              url: progress.videoUrl,
              subtitle: progress.courseTitle,
              startAt: start,
              progress: progress,
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: _HomeViewState._pad,
              child: SectionHeader(
                title: 'Continue Learning',
                actionLabel: progress == null ? null : 'Resume',
                onActionTap: progress == null ? null : resume,
              ),
            ),
            _HomeViewState._smallGap,
            Padding(
              padding: _HomeViewState._pad,
              child: progress == null
                  ? AppCard(
                      onTap: () => context.push(AppRoutes.courses),
                      child: Text(
                        'Start a lesson to continue from here',
                        style: AppTextStyles.body,
                      ),
                    )
                  : ContinueLearningCard(
                      course: ActiveCourse(
                        title: progress.videoTitle,
                        college: progress.courseTitle,
                        instructor: progress.chapterTitle,
                        imageUrl: progress.imageUrl,
                        watchedVideos: progress.videoIndex + 1,
                        totalVideos: progress.totalVideos < 1
                            ? 1
                            : progress.totalVideos,
                        progressFraction: progress.fraction,
                      ),
                      onTap: resume,
                    ),
            ),
          ],
        );
      },
    );
  }
}
