import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/utils/planner_dates.dart';
import '../cubit/planner_cubit.dart';
import 'add_task_sheet.dart';

/// بدون مهام باليوم المختار.
class EmptyAgenda extends StatelessWidget {
  const EmptyAgenda({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PlannerCubit>().state;
    final isPast = dateOnly(state.selectedDay).isBefore(dateOnly(state.today));

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Column(
        children: [
          Container(
            width: 52.r,
            height: 52.r,
            decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
            child: Icon(Icons.event_available_rounded, size: 26.sp, color: AppColors.primaryDark),
          ),
          SizedBox(height: 12.h),
          Text(
            isPast ? 'Nothing was planned' : 'Nothing planned',
            style: AppTextStyles.s16w600.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.textBlack,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            isPast
                ? 'Past days stay as a record. Plan today or a coming day.'
                : 'Plan a study session, quiz or assignment for this day.',
            textAlign: TextAlign.center,
            style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
          ),
          if (!isPast) ...[
            SizedBox(height: 14.h),
            OutlinedButton.icon(
              onPressed: () => AddTaskSheet.show(context),
              icon: Icon(Icons.add_rounded, size: 18.sp),
              label: const Text('Plan a session'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryDark,
                side: const BorderSide(color: AppColors.primary),
                textStyle: AppTextStyles.s14w600.copyWith(fontSize: 12.sp),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
