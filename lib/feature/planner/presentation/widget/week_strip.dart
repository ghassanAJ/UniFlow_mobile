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

/// شريط الأيام: أسبوع سابق + الحالي + أسبوع قادم (سكرول أفقي). الضغط بيختار اليوم.
/// نقطة صغيرة تحت اليوم إذا فيه مهام غير مكتملة.
class WeekStrip extends StatefulWidget {
  const WeekStrip({super.key});

  @override
  State<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends State<WeekStrip> {
  static const _daysBefore = 7; // أول الأسبوع الحالي = index 7
  static const _count = 21;

  late final ScrollController _controller;

  // عرض العنصر + الفاصل (ثابت → نقدر نحسب الـ offset)
  double get _extent => 58.w;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController(initialScrollOffset: _daysBefore * _extent);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82.h,
      child: BlocBuilder<PlannerCubit, PlannerState>(
        buildWhen: (p, c) =>
            p.selectedDay != c.selectedDay || p.today != c.today || p.busyDays != c.busyDays,
        builder: (context, state) {
          final weekStart = state.today.subtract(Duration(days: state.today.weekday - 1));
          return ListView.builder(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemExtent: _extent,
            itemCount: _count,
            itemBuilder: (context, i) {
              final day = dateOnly(weekStart.add(Duration(days: i - _daysBefore)));
              return Padding(
                padding: EdgeInsets.only(right: 6.w),
                child: _DayChip(
                  day: day,
                  selected: isSameDay(day, state.selectedDay),
                  isToday: isSameDay(day, state.today),
                  hasTasks: state.busyDays.contains(dayKey(day)),
                  onTap: () => context.read<PlannerCubit>().selectDay(day),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.day,
    required this.selected,
    required this.isToday,
    required this.hasTasks,
    required this.onTap,
  });

  final DateTime day;
  final bool selected;
  final bool isToday;
  final bool hasTasks;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.textWhite : AppColors.textBlack;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        margin: EdgeInsets.symmetric(vertical: 4.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryDark : AppColors.ligthGray,
          borderRadius: BorderRadius.circular(18.r),
          border: isToday && !selected ? Border.all(color: AppColors.primary, width: 1.2) : null,
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primaryDark.withAlpha(80),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              selected ? weekdayAbbr(day) : weekdayLetter(day),
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.textWhite.withAlpha(220) : AppColors.textGrey,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              '${day.day}',
              style: AppTextStyles.s16w600.copyWith(fontWeight: FontWeight.w800, color: fg),
            ),
            SizedBox(height: 3.h),
            Container(
              width: 5.r,
              height: 5.r,
              decoration: BoxDecoration(
                color: hasTasks
                    ? (selected ? AppColors.textWhite : AppColors.primary)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
