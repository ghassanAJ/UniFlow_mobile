import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

/// أيقونة الـ AI الصغيرة بجانب رسائله.
class BotAvatar extends StatelessWidget {
  const BotAvatar({super.key, this.size = 28});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.smart_toy_rounded,
        size: (size * .56).sp,
        color: AppColors.iconWhite,
      ),
    );
  }
}
