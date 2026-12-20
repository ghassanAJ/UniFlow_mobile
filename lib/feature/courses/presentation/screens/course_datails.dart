import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/design/design_system.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/course_details_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/course_details_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_about_tab.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_details_header.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_details_tabs.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_reviews_tab.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_list_skeleton.dart';
import 'package:uniflow/feature/program/presentation/widget/add_course_to_program_sheet.dart';

class CourseDatailScreen extends StatelessWidget {
  const CourseDatailScreen({super.key, required this.courseId});

  final int courseId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CourseDetailsCubit(di<CoursesRemoteDataSource>())
        ..getCourseById(courseId),
      child: _CourseDetailView(courseId: courseId),
    );
  }
}

class _CourseDetailView extends StatelessWidget {
  const _CourseDetailView({required this.courseId});

  final int courseId;

  static const _reviews = [
    CourseReview(
      author: 'Sara Ahmed',
      role: 'Product Designer',
      comment:
          'Clear lessons and strong practical examples. The design system module alone was worth it.',
      rating: 5,
      dateLabel: '2 weeks ago',
    ),
    CourseReview(
      author: 'Omar Khaled',
      role: 'CS Student',
      comment:
          'Great for beginners. I wish there were more Figma exercises, but the flow is easy to follow.',
      rating: 4,
      dateLabel: '1 month ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseDetailsCubit, CourseDetailsState>(
      builder: (context, state) {
        return switch (state.status) {
          CourseDetailsStatus.initial ||
          CourseDetailsStatus.loading =>
            const CourseDetailsSkeleton(),
          CourseDetailsStatus.failure => Scaffold(
              backgroundColor: context.ds.colors.background,
              body: _ErrorView(
                message: state.error ?? 'Failed to load course',
                onRetry: () => context
                    .read<CourseDetailsCubit>()
                    .getCourseById(courseId),
              ),
            ),
          CourseDetailsStatus.success when state.course == null => Scaffold(
              backgroundColor: context.ds.colors.background,
              body: const _ErrorView(message: 'Course not found'),
            ),
          CourseDetailsStatus.success => _CourseDetailBody(
              course: state.course!,
              chapters: state.course!.chapters,
              reviews: _reviews,
            ),
        };
      },
    );
  }
}

class _CourseDetailBody extends StatefulWidget {
  const _CourseDetailBody({
    required this.course,
    required this.chapters,
    required this.reviews,
  });

  final CourseModel course;
  final List<CourseChapterModel> chapters;
  final List<CourseReview> reviews;

  @override
  State<_CourseDetailBody> createState() => _CourseDetailBodyState();
}

class _CourseDetailBodyState extends State<_CourseDetailBody> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final chapters = widget.chapters;
    final reviews = widget.reviews;
    final colors = context.ds.colors;
    final pagePad = context.pagePadding;
    final teacher = course.teacher;
    final spec = course.specialization;
    final college = spec?.college;
    final image = (course.imageUrl?.trim().isNotEmpty ?? false)
        ? course.imageUrl!
        : 'https://placehold.co/900x600?text=Course';
    final teacherName = teacher?.name.trim().isNotEmpty == true
        ? teacher!.name.trim()
        : 'Instructor';
    final initials = _initials(teacherName);
    final ratingLabel = course.averageRating?.toStringAsFixed(1) ?? '—';

    return Scaffold(
      backgroundColor: colors.background,
      bottomNavigationBar: CourseDetailsEnrollBar(
        price: 0,
        onEnroll: () => showAddCourseToProgramSheet(
          context,
          courseId: course.id,
          alreadyEnrolled: course.enrolled == true,
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(bottom: AppSpacing.xxl.h),
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                pagePad.left,
                AppSpacing.screenVertical.h,
                pagePad.right,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
                    child: SizedBox(
                      width: double.infinity,
                      height: 220.h,
                      child: Image.network(
                        image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            ColoredBox(color: colors.surfaceMuted),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl.h),
                  CourseDetailsCategoryRow(
                    category: spec?.name ?? course.type ?? 'Course',
                    provider: college?.name ?? 'UniFlow',
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  DsText(
                    course.title,
                    role: DsTextRole.headline,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  CourseDetailsStatsRow(
                    rating: ratingLabel,
                    studentsLabel: course.status ?? 'Available',
                    videosLabel: '${chapters.length} chapters',
                    hoursLabel: course.type ?? 'Course',
                  ),
                  SizedBox(height: AppSpacing.md.h),
                  CourseDetailsInstructorRow(
                    name: teacherName,
                    subtitle: teacher?.email ?? teacher?.role ?? '',
                    initials: initials,
                    onViewProfile: () {},
                  ),
                ],
              ),
            ),
            CourseDetailsTabs(
              index: _tabIndex,
              onChanged: (i) => setState(() => _tabIndex = i),
            ),
            if (_tabIndex == 0)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  pagePad.left,
                  AppSpacing.md.h,
                  pagePad.right,
                  AppSpacing.xxl.h,
                ),
                child: chapters.isEmpty
                    ? Padding(
                        padding: EdgeInsets.symmetric(vertical: 48.h),
                        child: Center(
                          child: DsText(
                            'No chapters yet',
                            role: DsTextRole.body,
                            color: colors.textMuted,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          for (var i = 0; i < chapters.length; i++) ...[
                            if (i > 0) SizedBox(height: AppSpacing.sm.h),
                            _ChapterTile(
                              courseId: course.id,
                              courseTitle: course.title,
                              chapter: chapters[i],
                              index: i,
                            ),
                          ],
                        ],
                      ),
              ),
            if (_tabIndex == 1)
              CourseAboutTab(
                description: course.description?.trim().isNotEmpty == true
                    ? course.description!.trim()
                    : 'No description available.',
                level: course.type ?? '—',
                language: 'Arabic',
                lastUpdated: course.status ?? '',
                outcomes: const [],
                requirements: const [],
                includes: [
                  CourseAboutInclude(
                    icon: Icons.menu_book_outlined,
                    label: '${chapters.length} chapters',
                  ),
                  if (course.type != null)
                    CourseAboutInclude(
                      icon: Icons.category_outlined,
                      label: course.type!,
                    ),
                ],
              ),
            if (_tabIndex == 2)
              CourseReviewsTab(
                averageRating: course.averageRating ?? 0,
                totalReviews: reviews.length,
                ratingDistribution: const {
                  5: 1,
                  4: 1,
                  3: 0,
                  2: 0,
                  1: 0,
                },
                reviews: reviews,
                onWriteReview: () {},
              ),
          ],
        ),
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.characters.take(2).toString().toUpperCase();
    }
    return ('${parts.first.characters.first}${parts.last.characters.first}')
        .toUpperCase();
  }
}

class _ChapterTile extends StatelessWidget {
  const _ChapterTile({
    required this.courseId,
    required this.courseTitle,
    required this.chapter,
    required this.index,
  });

  final int courseId;
  final String courseTitle;
  final CourseChapterModel chapter;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final number =
        (chapter.sortOrder ?? (index + 1)).toString().padLeft(2, '0');
    final meta = <String>[
      if (chapter.videos.isNotEmpty) '${chapter.videos.length} videos',
      if (chapter.files.isNotEmpty) '${chapter.files.length} files',
      if (chapter.quiz != null) 'Quiz',
    ];
    final subtitle = meta.isNotEmpty
        ? meta.join(' • ')
        : (chapter.description?.trim().isNotEmpty == true
            ? chapter.description!.trim()
            : 'Chapter');

    return DsCard(
      variant: DsCardVariant.outlined,
      borderColor: colors.border,
      padding: EdgeInsets.all(AppSpacing.md.r),
      onTap: () => context.push(
        AppRoutes.chapterDetailsPath(courseId, chapter.id),
        extra: courseTitle,
      ),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
            ),
            child: DsText(
              number,
              role: DsTextRole.label,
              color: colors.primary,
            ),
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DsText(
                  chapter.title,
                  role: DsTextRole.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.xxs.h),
                DsText(subtitle, role: DsTextRole.caption),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 20.sp,
            color: colors.textMuted,
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DsText(
              message,
              role: DsTextRole.body,
              color: colors.textMuted,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: AppSpacing.md.h),
              TextButton(
                onPressed: onRetry,
                child: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
