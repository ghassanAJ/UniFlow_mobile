import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';

/// (🏛) Office of Academic Affairs / Engineering Faculty
class PublisherRow extends StatelessWidget {
  const PublisherRow({super.key, required this.publisher});

  final AnnouncementPublisher publisher;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DecoratedBox(
          decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
          child: SizedBox(
            width: 44.r,
            height: 44.r,
            child: Icon(Icons.account_balance_outlined, size: 22.sp, color: AppColors.primaryDark),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                publisher.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.s14w600.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textBlack,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                publisher.unit,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.s12w400.copyWith(fontSize: 11.sp, color: AppColors.textGrey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
