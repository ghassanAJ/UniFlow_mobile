import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

/// AppBar لشاشة قائمة المعلّمين.
class TeachersAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TeachersAppBar({
    super.key,
    this.title = 'Teachers',
    this.showBack = true,
    this.onBack,
    this.onSearch,
    this.onFilter,
    this.onProfile,
    this.avatar,
  });

  final String title;
  final bool showBack;
  final VoidCallback? onBack;
  final VoidCallback? onSearch;
  final VoidCallback? onFilter;
  final VoidCallback? onProfile;
  final ImageProvider? avatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundWhiteWidget,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      titleSpacing: showBack ? 0 : 16.w,
      leading: showBack
          ? IconButton(
              onPressed: onBack ??
                  () {
                    if (context.canPop()) context.pop();
                  },
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.textBlack,
              ),
            )
          : null,
      title: Row(
        children: [
          Container(
            width: 36.r,
            height: 36.r,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.groups_rounded,
              size: 20.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: AppTextStyles.s16w600.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textBlack,
                ),
              ),
              Text(
                'Faculty & Mentors',
                style: AppTextStyles.s12w400.copyWith(
                  color: AppColors.textGrey,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Search',
          onPressed: onSearch,
          icon: const Icon(Icons.search_rounded, color: AppColors.textBlack),
        ),
        IconButton(
          tooltip: 'Filter',
          onPressed: onFilter,
          icon: const Icon(Icons.tune_rounded, color: AppColors.textBlack),
        ),
        Padding(
          padding: EdgeInsets.only(right: 12.w, left: 2.w),
          child: GestureDetector(
            onTap: onProfile,
            child: Container(
              padding: EdgeInsets.all(2.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primarySoft, width: 1.5),
              ),
              child: CircleAvatar(
                radius: 14.r,
                backgroundColor: AppColors.primary,
                backgroundImage: avatar,
                child: avatar == null
                    ? Icon(
                        Icons.person_rounded,
                        size: 15.sp,
                        color: AppColors.iconWhite,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppColors.border.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
