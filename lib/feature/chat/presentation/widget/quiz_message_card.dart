import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/chat_message.dart';
import '../../data/models/chat_source.dart';
import '../cubit/chat_cubit.dart';
import '../utils/chat_time.dart';
import 'bot_avatar.dart';
import 'source_card.dart';

/// بطاقة كويز MCQ داخل الشات (من `POST /api/quiz`).
class QuizMessageCard extends StatelessWidget {
  const QuizMessageCard({super.key, required this.message, this.onSourceTap});

  final QuizMessage message;
  final ValueChanged<ChatSource>? onSourceTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatCubit>();
    final maxWidth = MediaQuery.sizeOf(context).width * .88;
    const letters = ['A', 'B', 'C', 'D', 'E', 'F'];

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
                      Row(
                        children: [
                          Icon(
                            Icons.quiz_outlined,
                            size: 18.r,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(
                              message.title,
                              style: AppTextStyles.s14w600.copyWith(
                                color: AppColors.textBlack,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (message.topic.isNotEmpty) ...[
                        SizedBox(height: 4.h),
                        Text(
                          message.topic,
                          style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                      if (message.submitted) ...[
                        SizedBox(height: 10.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.ligthPrimary,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            'Score: ${message.score}/${message.questions.length}',
                            style: AppTextStyles.s14w600.copyWith(
                              color: AppColors.textBlack,
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: 12.h),
                      for (var qi = 0; qi < message.questions.length; qi++) ...[
                        if (qi > 0) SizedBox(height: 14.h),
                        Text(
                          '${qi + 1}. ${message.questions[qi].question}',
                          style: AppTextStyles.s14w600.copyWith(
                            color: AppColors.textBlack,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        for (var oi = 0;
                            oi < message.questions[qi].options.length;
                            oi++)
                          Padding(
                            padding: EdgeInsets.only(bottom: 6.h),
                            child: _OptionTile(
                              letter:
                                  oi < letters.length ? letters[oi] : '${oi + 1}',
                              text: message.questions[qi].options[oi],
                              selected: message.selections[qi] == oi,
                              submitted: message.submitted,
                              isCorrect:
                                  message.questions[qi].answerIndex == oi,
                              onTap: message.submitted
                                  ? null
                                  : () => cubit.selectQuizOption(
                                        message.id,
                                        qi,
                                        oi,
                                      ),
                            ),
                          ),
                        if (message.submitted &&
                            message.questions[qi].explanation.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          Text(
                            message.questions[qi].explanation,
                            style: AppTextStyles.s12w400.copyWith(
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ],
                      if (!message.submitted) ...[
                        SizedBox(height: 12.h),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => cubit.submitQuiz(message.id),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.textWhite,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              'Check answers (${message.answeredCount}/${message.questions.length})',
                              style: AppTextStyles.s14w600.copyWith(
                                color: AppColors.textWhite,
                              ),
                            ),
                          ),
                        ),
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
                    ],
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  formatClock(message.createdAt),
                  style: AppTextStyles.s12w400.copyWith(
                    color: AppColors.textGrey,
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

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.letter,
    required this.text,
    required this.selected,
    required this.submitted,
    required this.isCorrect,
    this.onTap,
  });

  final String letter;
  final String text;
  final bool selected;
  final bool submitted;
  final bool isCorrect;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color border;
    Color bg;
    Color fg = AppColors.textBlack;

    if (submitted) {
      if (isCorrect) {
        border = const Color(0xFF2E7D32);
        bg = const Color(0xFFE8F5E9);
      } else if (selected) {
        border = AppColors.textRed;
        bg = const Color(0xFFFFEBEE);
      } else {
        border = AppColors.borderBrand;
        bg = AppColors.backgroundWhiteWidget;
      }
    } else if (selected) {
      border = AppColors.primary;
      bg = AppColors.ligthPrimary;
      fg = AppColors.primary;
    } else {
      border = AppColors.borderBrand;
      bg = AppColors.backgroundWhiteWidget;
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$letter.',
                style: AppTextStyles.s14w600.copyWith(color: fg),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  text,
                  style: AppTextStyles.s14w400.copyWith(color: fg),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
