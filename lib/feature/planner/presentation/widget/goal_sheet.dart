import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/planner_cubit.dart';

/// تعديل الهدف اليومي (ساعات) — Slider بخطوة نص ساعة + اختصارات.
class GoalSheet extends StatefulWidget {
  const GoalSheet({super.key});

  static Future<void> show(BuildContext context) {
    final cubit = context.read<PlannerCubit>();
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.backgroundWhiteWidget,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28.r))),
      builder: (_) => BlocProvider.value(value: cubit, child: const GoalSheet()),
    );
  }

  @override
  State<GoalSheet> createState() => _GoalSheetState();
}

class _GoalSheetState extends State<GoalSheet> {
  // ValueNotifier بدل setState
  late final ValueNotifier<double> _hours;

  @override
  void initState() {
    super.initState();
    _hours = ValueNotifier(context.read<PlannerCubit>().state.settings.dailyGoalHours);
  }

  @override
  void dispose() {
    _hours.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 14.h, 24.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(color: AppColors.borderBrand, borderRadius: BorderRadius.circular(4.r)),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Daily focus goal',
              style: AppTextStyles.s16w600.copyWith(fontWeight: FontWeight.w800, color: AppColors.textBlack),
            ),
            SizedBox(height: 4.h),
            Text(
              'How many hours do you want to study each day?',
              style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
            ),
            SizedBox(height: 16.h),
            ValueListenableBuilder<double>(
              valueListenable: _hours,
              builder: (context, hours, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      '${hours.toStringAsFixed(1)} hrs',
                      style: AppTextStyles.s20w600.copyWith(
                        fontSize: 34.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.primaryDark,
                      thumbColor: AppColors.primaryDark,
                      inactiveTrackColor: AppColors.track,
                      overlayColor: AppColors.primary.withAlpha(40),
                    ),
                    child: Slider(
                      value: hours.clamp(0.5, 12.0),
                      min: 0.5,
                      max: 12,
                      divisions: 23,
                      onChanged: (v) => _hours.value = v,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Wrap(
                    spacing: 8.w,
                    children: [
                      for (final h in const [2.0, 3.0, 4.0, 5.0, 6.0])
                        ChoiceChip(
                          label: Text('${h.toStringAsFixed(0)}h'),
                          selected: hours == h,
                          selectedColor: AppColors.primarySoft,
                          labelStyle: AppTextStyles.s12w400.copyWith(
                            fontWeight: FontWeight.w700,
                            color: hours == h ? AppColors.primaryDark : AppColors.textGrey,
                          ),
                          onSelected: (_) => _hours.value = h,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 18.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                onPressed: () {
                  context.read<PlannerCubit>().setDailyGoal(_hours.value);
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: AppColors.textWhite,
                  elevation: 0,
                  textStyle: AppTextStyles.s14w600,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
                ),
                child: const Text('Save goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
