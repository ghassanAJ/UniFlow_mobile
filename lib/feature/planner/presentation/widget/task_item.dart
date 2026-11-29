import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

import '../../data/models/study_task.dart';
import '../cubit/planner_cubit.dart';
import 'add_task_sheet.dart';
import 'completed_task_card.dart';
import 'focus_session_sheet.dart';
import 'scheduled_task_card.dart';
import 'urgent_task_card.dart';

/// عنصر أجندة واحد مع التفاعلات:
///  • سحب يمين  = تم / تراجع   • سحب يسار = حذف (مع Undo)
///  • ضغط مطوّل = تعديل        • Start Now / الأيقونة = جلسة تركيز
class TaskItem extends StatelessWidget {
  const TaskItem({super.key, required this.task});

  final StudyTask task;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PlannerCubit>();

    final Widget card;
    if (task.isDone) {
      card = CompletedTaskCard(task: task, onUndo: () => cubit.toggleDone(task.id));
    } else if (task.isUrgent) {
      card = UrgentTaskCard(task: task, onStart: () => FocusSessionSheet.start(context, taskId: task.id));
    } else {
      card = ScheduledTaskCard(task: task, onStart: () => FocusSessionSheet.start(context, taskId: task.id));
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Dismissible(
        key: ValueKey('dismiss-${task.id}'),
        background: _SwipeBackground(
          color: AppColors.textGreen,
          icon: task.isDone ? Icons.undo_rounded : Icons.check_rounded,
          alignment: Alignment.centerLeft,
        ),
        secondaryBackground: const _SwipeBackground(
          color: AppColors.textRed,
          icon: Icons.delete_outline_rounded,
          alignment: Alignment.centerRight,
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            cubit.toggleDone(task.id); // ما بنشيل العنصر، بس بنغيّر حالته
            return false;
          }
          return true;
        },
        onDismissed: (_) => cubit.deleteTask(task.id),
        child: GestureDetector(
          onLongPress: () => AddTaskSheet.show(context, initial: task),
          child: card,
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.color, required this.icon, required this.alignment});

  final Color color;
  final IconData icon;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(22.r)),
      child: Icon(icon, color: AppColors.iconWhite, size: 24.sp),
    );
  }
}
