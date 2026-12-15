import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';

/// 📅 Key Dates & Reminders — صفوف (label ........ value).
class KeyDatesCard extends StatelessWidget {
  const KeyDatesCard({super.key, required this.items, this.title = 'Key Dates & Reminders'});

  final List<KeyDateItem> items;
  final String title;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Padding(
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.event_note_outlined, size: 18.sp, color: AppColors.primaryDark),
                SizedBox(width: 8.w),
                Text(
                  title,
                  style: AppTextStyles.s14w600.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) SizedBox(height: 8.h),
              KeyDateRow(item: items[i]),
            ],
          ],
        ),
      ),
    );
  }
}

class KeyDateRow extends StatelessWidget {
  const KeyDateRow({super.key, required this.item});

  final KeyDateItem item;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.ligthGray,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.label,
                style: AppTextStyles.s12w400.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackText,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              item.value,
              textAlign: TextAlign.end,
              style: AppTextStyles.s12w400.copyWith(
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: item.highlighted ? AppColors.primaryDark : AppColors.textBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
