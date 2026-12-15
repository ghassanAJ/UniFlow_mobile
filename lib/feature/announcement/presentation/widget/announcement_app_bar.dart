import 'package:flutter/material.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import 'bookmark_action.dart';

/// Announcement Details  ........  🔖  ⤴
class AnnouncementAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AnnouncementAppBar({
    super.key,
    this.title = 'Announcement Details',
    this.isBookmarked = false,
    this.onBack,
    this.onShare,
    this.onBookmarkChanged,
  });

  final String title;
  final bool isBookmarked;
  final VoidCallback? onBack;
  final VoidCallback? onShare;
  final ValueChanged<bool>? onBookmarkChanged;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        onPressed: onBack ?? () => Navigator.maybePop(context),
        icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textBlack),
      ),
      title: Text(
        title,
        style: AppTextStyles.s14w600.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textBlack,
        ),
      ),
      actions: [
        BookmarkAction(initial: isBookmarked, onChanged: onBookmarkChanged),
        IconButton(
          onPressed: onShare,
          tooltip: 'Share',
          icon: const Icon(Icons.share_outlined, color: AppColors.textBlack),
        ),
      ],
    );
  }
}
