import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../utils/planner_format.dart';
import 'focus_session_sheet.dart';
import 'goal_sheet.dart';

/// TODAY'S FOCUS GOAL: 3.5 / 5.0 hrs completed · 70% · [Start Focus Session (25m)]
class FocusGoalCard extends StatelessWidget {
  const FocusGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 0),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.borderBrand),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: BlocSelector<PlannerCubit, PlannerState,
          ({int studied, int goal, double progress, bool isToday})>(
        selector: (s) => (
          studied: s.studiedMinutes,
          goal: s.goalMinutes,
          progress: s.progress,
          isToday: s.isToday,
        ),
        builder: (context, v) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                v.isToday ? 'TODAY’S FOCUS GOAL' : 'DAY’S FOCUS GOAL',
                style: AppTextStyles.s12w400.copyWith(
                  fontSize: 10.sp,
                  letterSpacing: .6,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textGrey,
                ),
              ),
              SizedBox(height: 6.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatHours(v.studied),
                    style: AppTextStyles.s20w600.copyWith(
                      fontSize: 30.sp,
                      height: 1,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textBlack,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => GoalSheet.show(context),
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 3.h),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                '/ ${formatHours(v.goal)} hrs completed',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Icon(Icons.edit_outlined, size: 12.sp, color: AppColors.textGrey),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.bolt_rounded, size: 14.sp, color: AppColors.primaryDark),
                        SizedBox(width: 3.w),
                        Text(
                          '${(v.progress * 100).round()}%',
                          style: AppTextStyles.s12w400.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: v.progress),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  builder: (_, value, __) => LinearProgressIndicator(
                    value: value,
                    minHeight: 7.h,
                    backgroundColor: AppColors.track,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primaryDark),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              const _FocusButton(),
            ],
          );
        },
      ),
    );
  }
}

/// الزر لحاله بيراقب المؤقّت (كل ثانية) — باقي الكرت ما بينرسم من جديد.
class _FocusButton extends StatelessWidget {
  const _FocusButton();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlannerCubit, PlannerState, ({bool active, bool running, int remaining})>(
      selector: (s) => (
        active: s.focus != null,
        running: s.focus?.isRunning ?? false,
        remaining: s.focus?.remainingSeconds ?? 0,
      ),
      builder: (context, v) {
        final label = !v.active
            ? 'Start Focus Session (25m)'
            : '${v.running ? 'Focus running' : 'Paused'} • ${formatClockSeconds(v.remaining)}';

        return SizedBox(
          width: double.infinity,
          height: 52.h,
          child: ElevatedButton.icon(
            onPressed: () => FocusSessionSheet.start(context),
            icon: Icon(v.active ? Icons.timer_outlined : Icons.play_arrow_rounded, size: 20.sp),
            label: Text(label),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: AppColors.textWhite,
              elevation: 0,
              textStyle: AppTextStyles.s14w600,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26.r)),
            ),
          ),
        );
      },
    );
  }
}
