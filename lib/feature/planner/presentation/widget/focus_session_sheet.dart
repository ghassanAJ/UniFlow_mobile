import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/focus_session.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../utils/planner_format.dart';

/// جلسة التركيز: حلقة تقدّم + مؤقّت + Pause/Resume/Stop (+ Mark task done إذا مرتبطة بمهمة).
/// تصغيرها (سحب لتحت) ما بيوقف الجلسة — الزر بالكرت بيرجّع يفتحها.
class FocusSessionSheet extends StatelessWidget {
  const FocusSessionSheet({super.key});

  /// بيبدأ جلسة (إذا ما في وحدة شغالة) وبيفتح الـ sheet.
  static Future<void> start(BuildContext context, {String? taskId}) {
    final cubit = context.read<PlannerCubit>();
    final active = cubit.state.focus;
    // إذا في جلسة لمهمة ثانية: startFocus بيعطي رسالة "خلّص الجلسة الحالية"
    if (active == null || (taskId != null && active.taskId != taskId)) {
      cubit.startFocus(taskId: taskId);
    }
    return show(context);
  }

  static Future<void> show(BuildContext context) {
    final cubit = context.read<PlannerCubit>();
    if (cubit.state.focus == null) return Future.value();
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.backgroundWhiteWidget,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28.r))),
      builder: (_) => BlocProvider.value(value: cubit, child: const FocusSessionSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlannerCubit, PlannerState>(
      // انتهت/توقفت الجلسة → سكّر الـ sheet
      listenWhen: (p, c) => p.focus != null && c.focus == null,
      listener: (context, _) {
        if (Navigator.of(context).canPop()) Navigator.of(context).pop();
      },
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 20.h),
          child: BlocSelector<PlannerCubit, PlannerState, ({FocusSession? focus, String? task})>(
            selector: (s) => (focus: s.focus, task: s.taskById(s.focus?.taskId)?.title),
            builder: (context, v) {
              final focus = v.focus;
              if (focus == null) return const SizedBox(height: 120);
              return _Body(focus: focus, taskTitle: v.task);
            },
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.focus, required this.taskTitle});

  final FocusSession focus;
  final String? taskTitle;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PlannerCubit>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40.w,
          height: 4.h,
          decoration: BoxDecoration(color: AppColors.borderBrand, borderRadius: BorderRadius.circular(4.r)),
        ),
        SizedBox(height: 18.h),
        Text(
          'FOCUS SESSION',
          style: AppTextStyles.s12w400.copyWith(
            fontSize: 10.sp,
            letterSpacing: .8,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          taskTitle ?? 'Free focus',
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.s16w600.copyWith(fontWeight: FontWeight.w800, color: AppColors.textBlack),
        ),
        SizedBox(height: 22.h),
        SizedBox(
          width: 210.r,
          height: 210.r,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: focus.progress,
                  strokeWidth: 10.r,
                  strokeCap: StrokeCap.round,
                  backgroundColor: AppColors.track,
                  valueColor: const AlwaysStoppedAnimation(AppColors.primaryDark),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatClockSeconds(focus.remainingSeconds),
                    style: AppTextStyles.s20w600.copyWith(
                      fontSize: 44.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textBlack,
                    ),
                  ),
                  Text(
                    focus.isRunning ? 'of ${focus.totalSeconds ~/ 60} min' : 'Paused',
                    style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _RoundAction(
              icon: Icons.stop_rounded,
              label: 'Stop',
              filled: false,
              onTap: cubit.stopFocus,
            ),
            SizedBox(width: 22.w),
            _RoundAction(
              icon: focus.isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
              label: focus.isRunning ? 'Pause' : 'Resume',
              filled: true,
              onTap: focus.isRunning ? cubit.pauseFocus : cubit.resumeFocus,
            ),
            SizedBox(width: 22.w),
            _RoundAction(
              icon: Icons.keyboard_arrow_down_rounded,
              label: 'Minimize',
              filled: false,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        if (focus.taskId != null) ...[
          SizedBox(height: 18.h),
          SizedBox(
            width: double.infinity,
            height: 46.h,
            child: OutlinedButton.icon(
              onPressed: cubit.finishFocusAndMarkDone,
              icon: Icon(Icons.check_circle_outline_rounded, size: 18.sp),
              label: const Text('Finish & mark task done'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryDark,
                side: const BorderSide(color: AppColors.primary),
                textStyle: AppTextStyles.s14w600.copyWith(fontSize: 13.sp),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = filled ? 68.r : 52.r;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: filled ? AppColors.primaryDark : AppColors.ligthGray,
              shape: BoxShape.circle,
              boxShadow: filled
                  ? [
                      BoxShadow(
                        color: AppColors.primaryDark.withAlpha(90),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              size: (filled ? 32 : 24).sp,
              color: filled ? AppColors.iconWhite : AppColors.textBlack,
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: AppTextStyles.s12w400.copyWith(
            fontSize: 10.5.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}
