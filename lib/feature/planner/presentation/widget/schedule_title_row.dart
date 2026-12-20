import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/utils/planner_dates.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../utils/planner_format.dart';
import 'add_task_sheet.dart';

/// Study Schedule + التاريخ المختار + زر [+ Plan].
class ScheduleTitleRow extends StatelessWidget {
  const ScheduleTitleRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: BlocSelector<PlannerCubit, PlannerState, ({DateTime day, bool isToday})>(
              selector: (s) => (day: s.selectedDay, isToday: s.isToday),
              builder: (context, v) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Study Schedule',
                    style: AppTextStyles.s20w600.copyWith(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textBlack,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          fullDate(v.day),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
                        ),
                      ),
                      if (!v.isToday) ...[
                        SizedBox(width: 8.w),
                        GestureDetector(
                          onTap: () => context.read<PlannerCubit>().goToToday(),
                          child: Text(
                            'Back to today',
                            style: AppTextStyles.s12w400.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 12.w),
          BlocSelector<PlannerCubit, PlannerState, bool>(
            selector: (s) => dateOnly(s.selectedDay).isBefore(dateOnly(s.today)),
            builder: (context, isPast) {
              return ElevatedButton.icon(
            onPressed: isPast ? null : () => AddTaskSheet.show(context),
            icon: Icon(Icons.add_rounded, size: 18.sp),
            label: const Text('Plan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: AppColors.textWhite,
              elevation: 0,
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
              textStyle: AppTextStyles.s14w600,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
            ),
          );
            },
          ),
        ],
      ),
    );
  }
}
