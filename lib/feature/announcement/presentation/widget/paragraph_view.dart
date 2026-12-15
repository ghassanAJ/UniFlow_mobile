import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/models/announcement_details.dart';

/// فقرة نص مع أجزاء عريضة. الـ runs جاهزة من الموديل فهون بس رسم.
class AnnouncementParagraphView extends StatelessWidget {
  const AnnouncementParagraphView({super.key, required this.paragraph});

  final AnnouncementParagraph paragraph;

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyles.s14w400.copyWith(
      fontSize: 14.sp,
      height: 1.6,
      color: AppColors.blackText,
    );
    return Text.rich(
      TextSpan(
        children: [
          for (final run in paragraph.runs)
            TextSpan(
              text: run.text,
              style: run.bold
                  ? const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textBlack)
                  : null,
            ),
        ],
      ),
      style: base,
    );
  }
}
