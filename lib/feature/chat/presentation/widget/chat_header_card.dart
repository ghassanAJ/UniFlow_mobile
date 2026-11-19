import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import 'bot_avatar.dart';

/// كرت الهيدر: Study AI Buddy + اسم الموديل + المادة المحددة + أزرار (فلتر المادة / محادثة جديدة).
class ChatHeaderCard extends StatelessWidget {
  const ChatHeaderCard({super.key, this.onFilterTap});

  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      ChatCubit,
      ChatState,
      ({String subtitle, bool online, String model})
    >(
      selector: (s) => (
        subtitle:
            '${s.selectedCourse?.title ?? 'All my courses'} • ${s.online ? 'Online' : 'Offline'}',
        online: s.online,
        model: s.modelName,
      ),
      builder: (context, v) {
        return Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhiteWidget,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColors.borderBrand),
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const BotAvatar(size: 40),
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 11.r,
                      height: 11.r,
                      decoration: BoxDecoration(
                        color: v.online
                            ? AppColors.messageSuccess
                            : AppColors.iconGrey,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.backgroundWhiteWidget,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Study AI Buddy',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.s14w600.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.textBlack,
                            ),
                          ),
                        ),
                        if (v.model.isNotEmpty) ...[
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 7.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primarySoft,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              v.model,
                              style: AppTextStyles.s12w400.copyWith(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      v.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.s12w400.copyWith(
                        fontSize: 10.5.sp,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              _CircleButton(icon: Icons.tune_rounded, onTap: onFilterTap),
              SizedBox(width: 6.w),
              _CircleButton(
                icon: Icons.refresh_rounded,
                onTap: () => context.read<ChatCubit>().newChat(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34.r,
        height: 34.r,
        decoration: BoxDecoration(
          color: AppColors.ligthGray,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.borderBrand),
        ),
        child: Icon(icon, size: 17.sp, color: AppColors.textBlack),
      ),
    );
  }
}
