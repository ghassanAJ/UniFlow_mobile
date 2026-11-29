import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../utils/planner_format.dart';

/// Today's Agenda ........ 3 Sessions Remaining
class AgendaHeader extends StatelessWidget {
  const AgendaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlannerCubit, PlannerState, ({bool isToday, DateTime day, int pending})>(
      selector: (s) => (isToday: s.isToday, day: s.selectedDay, pending: s.pendingCount),
      builder: (context, v) {
        final remaining = switch (v.pending) {
          0 => 'All done',
          1 => '1 Session Remaining',
          _ => '${v.pending} Sessions Remaining',
        };
        return Padding(
          padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 12.h),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  v.isToday ? 'Today’s Agenda' : '${weekdayFull(v.day)}’s Agenda',
                  style: AppTextStyles.s16w600.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textBlack,
                  ),
                ),
              ),
              Text(
                remaining,
                style: AppTextStyles.s12w400.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
