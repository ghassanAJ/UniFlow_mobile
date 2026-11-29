import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/study_task.dart';
import '../utils/planner_format.dart';

/// كرت المهمة العاجلة: [Urgent • 2:00 PM] ARCH 302 ... Due 11:59 PM / عنوان / وصف / ⏱ 45 min prep [Start Now →]
class UrgentTaskCard extends StatelessWidget {
  const UrgentTaskCard({super.key, required this.task, required this.onStart});

  final StudyTask task;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.ligthPrimary,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: AppColors.primarySoft, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  'Urgent • ${formatTime(task.startMinutes)}',
                  style: AppTextStyles.s12w400.copyWith(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textWhite,
                  ),
                ),
              ),
              if (task.course != null) ...[
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    task.course!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.s12w400.copyWith(
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              if (task.dueMinutes != null)
                Text(
                  'Due ${formatTime(task.dueMinutes!)}',
                  style: AppTextStyles.s12w400.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            task.title,
            style: AppTextStyles.s16w600.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.25,
              color: AppColors.textBlack,
            ),
          ),
          if (task.description.isNotEmpty) ...[
            SizedBox(height: 6.h),
            Text(
              task.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.s12w400.copyWith(height: 1.45, color: AppColors.textGrey),
            ),
          ],
          SizedBox(height: 12.h),
          Divider(height: 1, color: AppColors.primarySoft),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(Icons.timer_outlined, size: 15.sp, color: AppColors.textGrey),
              SizedBox(width: 5.w),
              Text(
                '${formatDuration(task.durationMin)} prep',
                style: AppTextStyles.s12w400.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onStart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: AppColors.textWhite,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  textStyle: AppTextStyles.s14w600.copyWith(fontSize: 12.sp),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Start Now'),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_forward_rounded, size: 14.sp),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
