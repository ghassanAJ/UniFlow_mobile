import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/study_task.dart';
import '../utils/planner_format.dart';
import '../utils/planner_icons.dart';

/// كرت مهمة عادية: 05:00 - 06:15 PM [Scheduled] / عنوان / وصف  ........  [أيقونة → بدء تركيز]
class ScheduledTaskCard extends StatelessWidget {
  const ScheduledTaskCard({super.key, required this.task, required this.onStart});

  final StudyTask task;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final subtitle = task.description.isNotEmpty
        ? task.description
        : [if (task.course != null) task.course!, taskTypeLabel(task.type)].join(' • ');

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        formatRange(task.startMinutes, task.endMinutes),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.s12w400.copyWith(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textBlack,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: AppColors.ligthGray,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        !task.pinned
                            ? 'Suggested'
                            : (task.spentMinutes > 0 ? '${task.spentMinutes} min done' : 'Scheduled'),
                        style: AppTextStyles.s12w400.copyWith(
                          fontSize: 9.5.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  task.title,
                  style: AppTextStyles.s16w600.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                    color: AppColors.textBlack,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: onStart,
            child: Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: AppColors.ligthGray,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(taskTypeIcon(task.type), size: 19.sp, color: AppColors.textBlack),
            ),
          ),
        ],
      ),
    );
  }
}
