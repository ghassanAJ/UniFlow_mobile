import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/quick_action.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

/// شريط الأزرار السريعة: [Explain Chapter 1] [Summarize Quiz] ...
class QuickActionsBar extends StatelessWidget {
  const QuickActionsBar({super.key, this.actions = defaultQuickActions});

  final List<QuickAction> actions;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ChatCubit, ChatState, bool>(
      selector: (s) => s.isStreaming,
      builder: (context, busy) {
        return SizedBox(
          height: 38.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: actions.length,
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemBuilder: (context, i) => _ActionChip(
              action: actions[i],
              enabled: !busy,
              onTap: () =>
                  context.read<ChatCubit>().sendQuickAction(actions[i]),
            ),
          ),
        );
      },
    );
  }
}

IconData _iconOf(QuickActionIcon icon) => switch (icon) {
  QuickActionIcon.sparkle => Icons.auto_awesome_rounded,
  QuickActionIcon.document => Icons.description_outlined,
  QuickActionIcon.quiz => Icons.quiz_outlined,
  QuickActionIcon.homework => Icons.edit_note_rounded,
};

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.action,
    required this.enabled,
    required this.onTap,
  });

  final QuickAction action;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : .5,
      child: Material(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(20.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(20.r),
          onTap: enabled ? onTap : null,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColors.borderBrand),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _iconOf(action.icon),
                  size: 14.sp,
                  color: AppColors.primary,
                ),
                SizedBox(width: 6.w),
                Text(
                  action.label,
                  style: AppTextStyles.s12w400.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
