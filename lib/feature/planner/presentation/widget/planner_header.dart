import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../utils/planner_format.dart';

/// الهيدر العلوي: 📅 Today, Nov 26 / Home + أزرار.
class PlannerHeader extends StatelessWidget {
  const PlannerHeader({super.key, this.onFilter, this.onProfile, this.onBack});

  final VoidCallback? onFilter;
  final VoidCallback? onProfile;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 16.w, 0),
      child: Row(
        children: [
          if (onBack != null) ...[
            IconButton(
              onPressed: onBack,
              icon: Icon(Icons.arrow_back_rounded, size: 22.sp, color: AppColors.textBlack),
            ),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocSelector<PlannerCubit, PlannerState, DateTime>(
                  selector: (s) => s.today,
                  builder: (context, today) => Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 12.sp, color: AppColors.primaryDark),
                      SizedBox(width: 5.w),
                      Text(
                        'Today, ${shortDate(today)}',
                        style: AppTextStyles.s12w400.copyWith(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Home',
                  style: AppTextStyles.s18w600.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onFilter,
            icon: Icon(Icons.tune_rounded, size: 22.sp, color: AppColors.textBlack),
          ),
          SizedBox(width: 4.w),
          GestureDetector(
            onTap: onProfile,
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: const BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
              child: Icon(Icons.person_outline_rounded, size: 18.sp, color: AppColors.iconWhite),
            ),
          ),
        ],
      ),
    );
  }
}
