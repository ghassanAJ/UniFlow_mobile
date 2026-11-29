import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/study_task.dart';
import '../utils/planner_format.dart';

/// كرت المهمة المكتملة: ✓ ~~عنوان~~ / 09:00 - 10:30 AM • Notes Synced ........ Completed
/// الضغط على الدائرة بيرجّعها غير مكتملة.
class CompletedTaskCard extends StatelessWidget {
  const CompletedTaskCard({super.key, required this.task, required this.onUndo});

  final StudyTask task;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final sub = [
      formatRange(task.startMinutes, task.endMinutes),
      if (task.description.isNotEmpty) task.description,
    ].join(' • ');

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundDisabled,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onUndo,
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary.withAlpha(90)),
              ),
              child: Icon(Icons.check_rounded, size: 18.sp, color: AppColors.primaryDark),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.s14w600.copyWith(
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: AppColors.textGrey,
                    color: AppColors.textGrey,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.s12w400.copyWith(fontSize: 10.5.sp, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            'Completed',
            style: AppTextStyles.s12w400.copyWith(
              fontSize: 10.5.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}
