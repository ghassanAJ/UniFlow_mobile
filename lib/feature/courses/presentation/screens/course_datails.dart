import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/design/design_system.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/feature/courses/data/models/course_model.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/course_details_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/course_details_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_about_tab.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_details_header.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_details_tabs.dart';
import 'package:uniflow/feature/courses/data/models/course_review_response.dart';
import 'package:uniflow/feature/courses/data/source/remote/review_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/review_cubit.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/review_state.dart';
import 'package:uniflow/feature/courses/presentation/widget/course_reviews_tab.dart';
import 'package:uniflow/feature/courses/presentation/widget/write_review_sheet.dart';
import 'package:uniflow/feature/courses/presentation/widget/courses_list_skeleton.dart';
import 'package:uniflow/feature/program/presentation/widget/add_course_to_program_sheet.dart';

class CourseDatailScreen extends StatelessWidget {
  const CourseDatailScreen({super.key, required this.courseId});

  final int courseId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CourseDetailsCubit(di<CoursesRemoteDataSource>())
            ..getCourseById(courseId),
        ),
        BlocProvider(
          create: (_) => ReviewCubit(
            remoteDataSource: di<ReviewRemoteDataSource>(),
          )..getReviews(courseId),
        ),
      ],
      child: _CourseDetailView(courseId: courseId),
    );
  }
}

class _CourseDetailView extends StatelessWidget {
  const _CourseDetailView({required this.courseId});

  final int courseId;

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
              courseId: courseId,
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
    required this.courseId,
  });

  final CourseModel course;
  final List<CourseChapterModel> chapters;
  final int courseId;

  @override
  State<_CourseDetailBody> createState() => _CourseDetailBodyState();
}

class _CourseDetailBodyState extends State<_CourseDetailBody> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final chapters = widget.chapters;
    final colors = context.ds.colors;
    final pagePad = context.pagePadding;
    final teacher = course.teacher;
    final spec = course.specialization;
    final college = spec?.college;
    final resolvedImage = BaseUrl.resolveMediaUrl(course.imageUrl);
    final image = resolvedImage.isNotEmpty
        ? resolvedImage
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
              _CourseReviewsSection(
                courseId: widget.courseId,
                fallbackAverage: course.averageRating ?? 0,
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

class _CourseReviewsSection extends StatelessWidget {
  const _CourseReviewsSection({
    required this.courseId,
    required this.fallbackAverage,
  });

  final int courseId;
  final double fallbackAverage;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewCubit, ReviewState>(
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const _ReviewsSkeleton(),
          loading: () => const _ReviewsSkeleton(),
          error: (message) => _ErrorView(
            message: message,
            onRetry: () => context.read<ReviewCubit>().getReviews(courseId),
          ),
          success: (data) {
            final userName = context.read<AppCubit>().state.user?.name.trim();
            final mine = _ownReview(data.reviews, userName);
            final distribution = <int, int>{for (var star = 1; star <= 5; star++) star: 0};
            for (final review in data.reviews) {
              if (review.rating >= 1 && review.rating <= 5) {
                distribution[review.rating] = (distribution[review.rating] ?? 0) + 1;
              }
            }
            return CourseReviewsTab(
              averageRating: data.averageRating ?? fallbackAverage,
              totalReviews: data.reviewsCount,
              ratingDistribution: distribution,
              reviews: [
                for (final review in data.reviews)
                  CourseReview(
                    author: review.studentName?.trim().isNotEmpty == true
                        ? review.studentName!.trim()
                        : 'Student',
                    comment: review.message,
                    rating: review.rating.toDouble(),
                    dateLabel: _reviewDate(review.publishedAt),
                  ),
              ],
              onWriteReview: () => showWriteReviewSheet(
                context,
                courseId: courseId,
                existing: mine,
              ),
            );
          },
          orElse: () => const _ReviewsSkeleton(),
        );
      },
    );
  }
}

class _ReviewsSkeleton extends StatelessWidget {
  const _ReviewsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const AppSkeletonizer(
      child: CourseReviewsTab(
        averageRating: 4,
        totalReviews: 2,
        reviews: [
          CourseReview(
            author: 'Student name',
            comment: 'A useful review about this course.',
            rating: 5,
            dateLabel: 'Today',
          ),
        ],
      ),
    );
  }
}

CourseReviewResponse? _ownReview(List<CourseReviewResponse> reviews, String? name) {
  final normalized = name?.trim().toLowerCase() ?? '';
  if (normalized.isEmpty) return null;
  for (final review in reviews) {
    if ((review.studentName ?? '').trim().toLowerCase() == normalized) {
      return review;
    }
  }
  return null;
}

String _reviewDate(String? iso) {
  final parsed = DateTime.tryParse(iso ?? '');
  if (parsed == null) return '';
  return '${parsed.day}/${parsed.month}/${parsed.year}';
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
