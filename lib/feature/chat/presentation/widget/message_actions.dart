import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/chat_message.dart';
import '../../data/models/quick_action.dart';
import '../cubit/chat_cubit.dart';

/// Copy · Simpler · 👍 👎 — تحت كل جواب مكتمل.
class MessageActions extends StatelessWidget {
  const MessageActions({super.key, required this.message});

  final AssistantMessage message;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatCubit>();

    return Row(
      children: [
        _PillAction(
          icon: Icons.copy_rounded,
          label: 'Copy',
          onTap: () async {
            final messenger = ScaffoldMessenger.of(context);
            await Clipboard.setData(ClipboardData(text: message.text));
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('Copied to clipboard'),
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
          },
        ),
        SizedBox(width: 8.w),
        _PillAction(
          icon: Icons.auto_awesome_rounded,
          label: 'Simpler',
          onTap: () => cubit.send(simplerPrompt),
        ),
        const Spacer(),
        _FeedbackButton(
          icon: Icons.thumb_up_alt_outlined,
          activeIcon: Icons.thumb_up_alt_rounded,
          active: message.feedback == MessageFeedback.up,
          onTap: () => cubit.setFeedback(message.id, MessageFeedback.up),
        ),
        _FeedbackButton(
          icon: Icons.thumb_down_alt_outlined,
          activeIcon: Icons.thumb_down_alt_rounded,
          active: message.feedback == MessageFeedback.down,
          onTap: () => cubit.setFeedback(message.id, MessageFeedback.down),
        ),
      ],
    );
  }
}

class _PillAction extends StatelessWidget {
  const _PillAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.backgroundPrimary,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.borderBrand),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13.sp, color: AppColors.textGrey),
            SizedBox(width: 5.w),
            Text(
              label,
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackButton extends StatelessWidget {
  const _FeedbackButton({
    required this.icon,
    required this.activeIcon,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 18.r,
      child: Padding(
        padding: EdgeInsets.all(6.r),
        child: Icon(
          active ? activeIcon : icon,
          size: 16.sp,
          color: active ? AppColors.primary : AppColors.textGrey,
        ),
      ),
    );
  }
}
