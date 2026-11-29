import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';

/// ● Fall 2026 • Week 8  ........  🔥 14-day streak
class TermStreakRow extends StatelessWidget {
  const TermStreakRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlannerCubit, PlannerState, ({String term, int week, int streak})>(
      selector: (s) => (term: s.settings.termLabel, week: s.week, streak: s.settings.streakDays),
      builder: (context, v) {
        return Padding(
          padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 0),
          child: Row(
            children: [
              Container(
                width: 6.r,
                height: 6.r,
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              ),
              SizedBox(width: 6.w),
              Text(
                '${v.term} • Week ${v.week}',
                style: AppTextStyles.s12w400.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey,
                ),
              ),
              const Spacer(),
              if (v.streak > 0)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.local_fire_department_rounded, size: 14.sp, color: AppColors.primaryDark),
                      SizedBox(width: 4.w),
                      Text(
                        '${v.streak}-day streak',
                        style: AppTextStyles.s12w400.copyWith(
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
