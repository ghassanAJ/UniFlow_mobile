import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';

/// لون كل تصنيف — عدّل من هون فقط.
Color categoryColor(AnnouncementCategory c) => switch (c) {
      AnnouncementCategory.exams => AppColors.primaryDark,
      AnnouncementCategory.academic => AppColors.messageInfo,
      AnnouncementCategory.events => AppColors.textGreen,
      AnnouncementCategory.general => AppColors.textGrey,
    };

/// ● Exams
class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.category});

  final AnnouncementCategory category;

  @override
  Widget build(BuildContext context) {
    final color = categoryColor(category);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: SizedBox(width: 6.r, height: 6.r),
            ),
            SizedBox(width: 6.w),
            Text(
              category.label,
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
