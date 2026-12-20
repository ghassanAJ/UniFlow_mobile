import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_course.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_mapper.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_profile.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_details_cubit.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_details_state.dart';
import 'package:uniflow/feature/teacher/presentation/widget/profile_tab_bar.dart';
import 'package:uniflow/feature/teacher/presentation/widget/section_title.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_app_bar.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_course_card.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_details_skeleton.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_profile_header.dart';
import 'package:uniflow/feature/program/presentation/widget/add_course_to_program_sheet.dart';

class TeacherProfileScreen extends StatelessWidget {
  const TeacherProfileScreen({
    super.key,
    required this.teacherId,
    this.bottomSpace = 24,
  });

  final int teacherId;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeacherDetailsCubit(
        remoteDataSource: di<TeacherRemoteDataSource>(),
      )..getTeacherById(teacherId),
      child: _TeacherProfileView(
        teacherId: teacherId,
        bottomSpace: bottomSpace,
      ),
    );
  }
}

class _TeacherProfileView extends StatefulWidget {
  const _TeacherProfileView({
    required this.teacherId,
    required this.bottomSpace,
  });

  final int teacherId;
  final double bottomSpace;

  @override
  State<_TeacherProfileView> createState() => _TeacherProfileViewState();
}

class _TeacherProfileViewState extends State<_TeacherProfileView> {
  bool _following = false;
  bool _saved = false;
  final Set<String> _bookmarked = {};

  void _toggleBookmark(String id) => setState(() {
        _bookmarked.contains(id) ? _bookmarked.remove(id) : _bookmarked.add(id);
      });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherDetailsCubit, TeacherDetailsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const TeacherDetailsSkeleton(),
          loading: () => const TeacherDetailsSkeleton(),
          error: (message) => Scaffold(
            appBar: TeacherAppBar(onMore: () {}, onProfile: () {}),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => context
                          .read<TeacherDetailsCubit>()
                          .getTeacherById(widget.teacherId),
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          success: (teacher) {
            final profile = teacher.toProfile();
            final courses = teacher.toTeacherCourses();
            return _TeacherProfileBody(
              profile: profile,
              courses: courses,
              following: _following,
              saved: _saved,
              bookmarked: _bookmarked,
              bottomSpace: widget.bottomSpace,
              onFollow: () => setState(() => _following = !_following),
              onSave: () => setState(() => _saved = !_saved),
              onBookmark: _toggleBookmark,
            );
          },
        );
      },
    );
  }
}

class _TeacherProfileBody extends StatelessWidget {
  const _TeacherProfileBody({
    required this.profile,
    required this.courses,
    required this.following,
    required this.saved,
    required this.bookmarked,
    required this.bottomSpace,
    required this.onFollow,
    required this.onSave,
    required this.onBookmark,
  });

  final TeacherProfile profile;
  final List<TeacherCourse> courses;
  final bool following;
  final bool saved;
  final Set<String> bookmarked;
  final double bottomSpace;
  final VoidCallback onFollow;
  final VoidCallback onSave;
  final ValueChanged<String> onBookmark;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.backgroundPrimary,
        appBar: TeacherAppBar(onMore: () {}, onProfile: () {}),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
                child: TeacherProfileHeader(
                  profile: profile,
                  isFollowing: following,
                  isSaved: saved,
                  onFollow: onFollow,
                  onSave: onSave,
                  onShare: () {},
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
                child: ProfileTabBar(
                  items: [
                    ProfileTabItem('Courses', count: courses.length),
                    const ProfileTabItem('About'),
                    ProfileTabItem('Reviews', count: profile.reviewsCount),
                  ],
                ),
              ),
            ),
            _TabContent(
              courses: courses,
              profile: profile,
              bookmarked: bookmarked,
              onBookmark: onBookmark,
              bottomSpace: bottomSpace,
            ),
          ],
        ),
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({
    required this.courses,
    required this.profile,
    required this.bookmarked,
    required this.onBookmark,
    required this.bottomSpace,
  });

  final List<TeacherCourse> courses;
  final TeacherProfile profile;
  final Set<String> bookmarked;
  final ValueChanged<String> onBookmark;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        switch (controller.index) {
          case 0:
            if (courses.isEmpty) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, bottomSpace.h),
                  child: Center(
                    child: Text(
                      'No courses yet',
                      style: AppTextStyles.s14w400.copyWith(
                        color: AppColors.textGrey,
                      ),
                    ),
                  ),
                ),
              );
            }
            return SliverMainAxisGroup(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                    child: SectionTitle(
                      title: 'Available Courses',
                      subtitle: 'Structured cohorts and on-demand syllabus',
                      trailing: '${courses.length} Enrolling Now',
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, bottomSpace.h),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, i) {
                      final c = courses[i];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: TeacherCourseCard(
                          course: c,
                          isBookmarked: bookmarked.contains(c.id),
                          onBookmark: () => onBookmark(c.id),
                          onEnroll: () {
                            final id = int.tryParse(c.id);
                            if (id == null) return;
                            showAddCourseToProgramSheet(context, courseId: id);
                          },
                          onTap: () {},
                        ),
                      );
                    }, childCount: courses.length),
                  ),
                ),
              ],
            );
          case 1:
            return SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, bottomSpace.h),
                child: Text(
                  profile.bio,
                  style: AppTextStyles.s14w400.copyWith(
                    height: 1.6,
                    color: AppColors.textGrey,
                  ),
                ),
              ),
            );
          default:
            return SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 32.h, 16.w, bottomSpace.h),
                child: Center(
                  child: Text(
                    'Reviews (${profile.reviewsCount}) — قريباً',
                    style: AppTextStyles.s14w500.copyWith(
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
              ),
            );
        }
      },
    );
  }
}
