import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/chat_message.dart';
import '../../data/models/chat_source.dart';
import '../cubit/chat_cubit.dart';
import '../utils/chat_time.dart';
import 'bot_avatar.dart';
import 'message_actions.dart';
import 'rich_content.dart';
import 'source_card.dart';
import 'typing_dots.dart';

/// فقاعة رد الـ AI: محتوى غني + مصادر + أزرار + وقت.
class AssistantBubble extends StatelessWidget {
  const AssistantBubble({super.key, required this.message, this.onSourceTap});

  final AssistantMessage message;
  final ValueChanged<ChatSource>? onSourceTap;

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.sizeOf(context).width * .78;
    final waiting = message.isStreaming && message.blocks.isEmpty;
    final showActions =
        !message.isStreaming && !message.isLocal && message.error == null;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BotAvatar(),
        SizedBox(width: 8.w),
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundWhiteWidget,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(4.r),
                      topRight: Radius.circular(18.r),
                      bottomLeft: Radius.circular(18.r),
                      bottomRight: Radius.circular(18.r),
                    ),
                    border: Border.all(color: AppColors.borderBrand),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (waiting)
                        const TypingDots()
                      else if (message.blocks.isNotEmpty)
                        RichContent(blocks: message.blocks),
                      if (message.error != null) ...[
                        if (message.blocks.isNotEmpty) SizedBox(height: 10.h),
                        _ErrorRow(message: message),
                      ],
                      if (message.sources.isNotEmpty) ...[
                        SizedBox(height: 12.h),
                        for (final s in message.sources)
                          Padding(
                            padding: EdgeInsets.only(bottom: 6.h),
                            child: SourceCard(
                              source: s,
                              onTap: onSourceTap == null
                                  ? null
                                  : () => onSourceTap!(s),
                            ),
                          ),
                      ],
                      if (showActions) ...[
                        SizedBox(height: 6.h),
                        MessageActions(message: message),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 4.h),
                Padding(
                  padding: EdgeInsets.only(left: 4.w),
                  child: Text(
                    formatClock(message.createdAt),
                    style: AppTextStyles.s12w400.copyWith(
                      fontSize: 10.sp,
                      color: AppColors.textGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorRow extends StatelessWidget {
  const _ErrorRow({required this.message});

  final AssistantMessage message;

  @override
  Widget build(BuildContext context) {
    final canRetry = message.question != null && !message.isStreaming;

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.textRed.withAlpha(18),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 16.sp,
            color: AppColors.textRed,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.error!,
                  style: AppTextStyles.s12w400.copyWith(
                    fontSize: 11.5.sp,
                    color: AppColors.textRed,
                  ),
                ),
                if (canRetry)
                  GestureDetector(
                    onTap: () => context.read<ChatCubit>().retry(message.id),
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.h),
                      child: Text(
                        'Try again',
                        style: AppTextStyles.s12w400.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
