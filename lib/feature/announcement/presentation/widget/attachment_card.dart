import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';
import 'download_button.dart';

/// [📄] Midterm_Schedule_Fall2024.pdf / 2.4 MB • PDF Document ........ (⬇)
class AttachmentCard extends StatelessWidget {
  const AttachmentCard({super.key, required this.attachment, this.onDownload});

  final AnnouncementAttachment attachment;
  final Future<bool> Function(AnnouncementAttachment attachment)? onDownload;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: SizedBox(
                width: 44.r,
                height: 44.r,
                child: Icon(Icons.picture_as_pdf_outlined, size: 22.sp, color: AppColors.primaryDark),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attachment.name,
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
                    '${attachment.sizeLabel} • ${attachment.typeLabel}',
                    style: AppTextStyles.s12w400.copyWith(fontSize: 11.sp, color: AppColors.textGrey),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            DownloadButton(
              onDownload: onDownload == null ? null : () => onDownload!(attachment),
            ),
          ],
        ),
      ),
    );
  }
}
