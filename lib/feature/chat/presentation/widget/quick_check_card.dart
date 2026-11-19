import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/chat_message.dart';
import '../cubit/chat_cubit.dart';
import '../utils/chat_time.dart';
import 'bot_avatar.dart';

/// "Quick Concept Check" — [Yes, test me!] [Later]
class QuickCheckCard extends StatelessWidget {
  const QuickCheckCard({super.key, required this.message});

  final QuickCheckMessage message;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatCubit>();
    final maxWidth = MediaQuery.sizeOf(context).width * .78;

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
                          Container(
                            width: 24.r,
                            height: 24.r,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Icon(
                              Icons.bolt_rounded,
                              size: 15.sp,
                              color: AppColors.iconWhite,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'Quick Concept Check',
                            style: AppTextStyles.s14w600.copyWith(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textBlack,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Would you like a 60-second challenge on what we just covered '
                        'to secure this lesson in your memory streak?',
                        style: AppTextStyles.s12w400.copyWith(
                          fontSize: 12.sp,
                          height: 1.5,
                          color: AppColors.textGrey,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: SizedBox(
                              height: 38.h,
                              child: ElevatedButton(
                                onPressed: () =>
                                    cubit.startQuickCheck(message.id),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryDark,
                                  foregroundColor: AppColors.textWhite,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  textStyle: AppTextStyles.s14w600.copyWith(
                                    fontSize: 12.sp,
                                  ),
                                ),
                                child: const Text('Yes, test me!'),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: 38.h,
                              child: TextButton(
                                onPressed: () =>
                                    cubit.dismissQuickCheck(message.id),
                                style: TextButton.styleFrom(
                                  backgroundColor: AppColors.ligthGray,
                                  foregroundColor: AppColors.textGrey,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  textStyle: AppTextStyles.s14w600.copyWith(
                                    fontSize: 12.sp,
                                  ),
                                ),
                                child: const Text('Later'),
                              ),
                            ),
                          ),
                        ],
                      ),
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
