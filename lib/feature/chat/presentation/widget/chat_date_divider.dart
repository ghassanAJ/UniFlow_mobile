import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../utils/chat_time.dart';

/// "Today • 10:14 AM"
class ChatDateDivider extends StatelessWidget {
  const ChatDateDivider({super.key, required this.time});

  final DateTime time;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: AppColors.ligthGray,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          '${dayLabel(time, DateTime.now())} • ${formatClock(time)}',
          style: AppTextStyles.s12w400.copyWith(
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textGrey,
          ),
        ),
      ),
    );
  }
}
