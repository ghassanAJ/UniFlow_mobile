import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';
import '../utils/announcement_format.dart';
import 'category_chip.dart';
import 'publisher_row.dart';

/// [● Exams]  ........  Oct 24, 2024 • 10:30 AM / العنوان / الناشر
class AnnouncementHeader extends StatelessWidget {
  const AnnouncementHeader({super.key, required this.announcement});

  final AnnouncementDetails announcement;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CategoryChip(category: announcement.category),
            const Spacer(),
            Text(
              formatPublished(announcement.publishedAt),
              style: AppTextStyles.s12w400.copyWith(fontSize: 11.sp, color: AppColors.textGrey),
            ),
          ],
        ),
        SizedBox(height: 14.h),
        Text(
          announcement.title,
          style: AppTextStyles.s20w600.copyWith(
            fontSize: 22.sp,
            height: 1.3,
            fontWeight: FontWeight.w800,
            color: AppColors.textBlack,
          ),
        ),
        SizedBox(height: 16.h),
        PublisherRow(publisher: announcement.publisher),
      ],
    );
  }
}
