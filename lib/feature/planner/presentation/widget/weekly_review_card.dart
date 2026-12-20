import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

import '../../data/models/study_task.dart';
import '../../data/utils/planner_dates.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';

/// تقييم الأسبوع: أعمدة مزدوجة مثل بطاقة التقدم، من الجدول المحفوظ محلياً.
class WeeklyReviewCard extends StatelessWidget {
  const WeeklyReviewCard({super.key});

  static const _light = AppColors.secondary;
  static const _dark = AppColors.primary;
  static const _card = AppColors.ligthPrimary;
  static const _label = AppColors.textGrey;
  static const _title = AppColors.textBlack;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlannerCubit, PlannerState>(
      buildWhen: (previous, current) =>
          previous.tasks != current.tasks ||
          previous.freeFocus != current.freeFocus ||
          previous.selectedDay != current.selectedDay ||
          previous.settings != current.settings,
      builder: (context, state) {
        final days = _weekBars(state);
        final maxValue = days.fold<int>(
          1,
          (maxValue, day) =>
              day.total > maxValue ? day.total : maxValue,
        );

        return Container(
          margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 4.h),
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 14.h),
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(22.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This week',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: _title,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Saved on this device',
                style: TextStyle(fontSize: 11.sp, color: _label),
              ),
              SizedBox(height: 16.h),
              SizedBox(
                height: 132.h,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final day in days)
                      Expanded(
                        child: _DayColumn(
                          day: day,
                          maxValue: maxValue,
                          selected: isSameDay(day.date, state.selectedDay),
                          onTap: () =>
                              context.read<PlannerCubit>().selectDay(day.date),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 14.h),
              const _QuickAddRow(),
            ],
          ),
        );
      },
    );
  }
}

class _DayBar {
  const _DayBar({
    required this.date,
    required this.label,
    required this.studied,
    required this.planned,
  });

  final DateTime date;
  final String label;
  final int studied;
  final int planned;

  int get total {
    final value = studied > planned ? studied : planned;
    return value <= 0 ? 8 : value;
  }
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({
    required this.day,
    required this.maxValue,
    required this.selected,
    required this.onTap,
  });

  final _DayBar day;
  final int maxValue;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final barMax = 104.h;
    final height = ((day.total / maxValue) * barMax).clamp(8.h, barMax);
    final studiedShare = day.studied <= 0 ? 0.0 : (day.studied / day.total).clamp(0.0, 1.0);
    final darkHeight = height * studiedShare;
    final lightHeight = height - darkHeight;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (lightHeight > 0)
                  Container(
                    width: 28.w,
                    height: lightHeight,
                    color: WeeklyReviewCard._light,
                  ),
                if (darkHeight > 0)
                  Container(
                    width: 28.w,
                    height: darkHeight,
                    color: WeeklyReviewCard._dark,
                  ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            day.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              color: selected
                  ? WeeklyReviewCard._title
                  : WeeklyReviewCard._label,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAddRow extends StatelessWidget {
  const _QuickAddRow();

  void _add(
    BuildContext context, {
    required String title,
    required TaskType type,
    required int minutes,
  }) {
    final cubit = context.read<PlannerCubit>();
    final day = cubit.state.selectedDay;
    final now = DateTime.now();
    var start = isSameDay(day, cubit.state.today)
        ? (((now.hour * 60 + now.minute + 14) ~/ 15) * 15)
        : 9 * 60;
    if (start > 23 * 60) start = 23 * 60;
    cubit.addTask(
      title: title,
      date: day,
      startMinutes: start,
      durationMin: minutes,
      type: type,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPast = context.select<PlannerCubit, bool>(
      (cubit) => dateOnly(cubit.state.selectedDay).isBefore(dateOnly(cubit.state.today)),
    );
    if (isPast) return const SizedBox.shrink();

    return Row(
      children: [
        _Chip(
          label: 'Study 25m',
          onTap: () => _add(
            context,
            title: 'Study session',
            type: TaskType.study,
            minutes: 25,
          ),
        ),
        SizedBox(width: 8.w),
        _Chip(
          label: 'Lecture 1h',
          onTap: () => _add(
            context,
            title: 'Lecture',
            type: TaskType.lecture,
            minutes: 60,
          ),
        ),
        SizedBox(width: 8.w),
        _Chip(
          label: 'Quiz',
          onTap: () => _add(
            context,
            title: 'Quiz review',
            type: TaskType.quiz,
            minutes: 45,
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: WeeklyReviewCard._title,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

List<_DayBar> _weekBars(PlannerState state) {
  const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final start = dateOnly(
    state.selectedDay.subtract(Duration(days: state.selectedDay.weekday - 1)),
  );
  final goal = state.goalMinutes;

  return [
    for (var i = 0; i < 7; i++)
      () {
        final day = start.add(Duration(days: i));
        var studied = state.freeFocus[dayKey(day)] ?? 0;
        var planned = 0;
        for (final task in state.tasks) {
          if (!isSameDay(task.date, day)) continue;
          studied += task.studiedMinutes;
          planned += task.durationMin;
        }
        if (planned < studied) planned = studied;
        if (planned == 0) planned = goal > 0 ? 12 : 8;
        return _DayBar(
          date: day,
          label: labels[i],
          studied: studied,
          planned: planned,
        );
      }(),
  ];
}
