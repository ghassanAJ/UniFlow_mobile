import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/chat_course.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

/// Bottom sheet لاختيار المادة (فلتر): بيرسل course_id مع كل سؤال.
class CourseFilterSheet extends StatelessWidget {
  const CourseFilterSheet({super.key});

  static Future<void> show(BuildContext context) {
    final cubit = context.read<ChatCubit>();
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.backgroundWhiteWidget,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const CourseFilterSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        child:
            BlocSelector<
              ChatCubit,
              ChatState,
              ({List<ChatCourse> courses, String? selected})
            >(
              selector: (s) =>
                  (courses: s.courses, selected: s.selectedCourseId),
              builder: (context, v) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40.w,
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: AppColors.borderBrand,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    Text(
                      'Ask about',
                      style: AppTextStyles.s16w600.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.textBlack,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'The tutor answers using only the lectures of the selected course.',
                      style: AppTextStyles.s12w400.copyWith(
                        color: AppColors.textGrey,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _Option(
                      title: 'All my courses',
                      selected: v.selected == null,
                      onTap: () => _pick(context, null),
                    ),
                    if (v.courses.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Text(
                          'You are not enrolled in any course yet.',
                          style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.textGrey,
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: v.courses.length,
                          itemBuilder: (context, i) {
                            final c = v.courses[i];
                            return _Option(
                              title: c.title,
                              subtitle: c.courseId == c.title
                                  ? null
                                  : c.courseId,
                              selected: v.selected == c.courseId,
                              onTap: () => _pick(context, c.courseId),
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
      ),
    );
  }

  void _pick(BuildContext context, String? courseId) {
    context.read<ChatCubit>().selectCourse(courseId);
    Navigator.of(context).pop();
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.title,
    this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: selected ? AppColors.primarySoft : AppColors.backgroundPrimary,
        borderRadius: BorderRadius.circular(14.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(14.r),
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: selected ? AppColors.primary : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.s14w600.copyWith(
                          color: AppColors.textBlack,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: AppTextStyles.s12w400.copyWith(
                            fontSize: 10.5.sp,
                            color: AppColors.textGrey,
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  selected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  size: 20.sp,
                  color: selected ? AppColors.primary : AppColors.textGrey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
