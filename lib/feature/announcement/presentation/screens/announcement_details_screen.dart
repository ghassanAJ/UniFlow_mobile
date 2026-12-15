import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

import '../../data/models/announcement_details.dart';
import '../models/announcement_actions.dart';
import '../widget/add_to_schedule_bar.dart';
import '../widget/announcement_app_bar.dart';
import '../widget/announcement_header.dart';
import '../widget/attachment_card.dart';
import '../widget/key_dates_card.dart';
import '../widget/paragraph_view.dart';

/// شاشة تفاصيل الإعلان.
///
/// الأداء:
///  • CustomScrollView + Slivers lazy (الفقرات والمرفقات بتنبني وقت الحاجة).
///  • الشاشة نفسها بدون state: الحفظ/التنزيل/الإضافة بـ ValueNotifier داخل أزرارها.
///  • النص الغني (**عريض**) محلَّل مسبقاً بالموديل — صفر parsing بالـ build.
///  • بدون Opacity/blur/ظلال ثقيلة؛ الكروت DecoratedBox.
class AnnouncementDetailsScreen extends StatelessWidget {
  const AnnouncementDetailsScreen({
    super.key,
    required this.announcement,
    this.actions = const AnnouncementActions(),
  });

  final AnnouncementDetails announcement;
  final AnnouncementActions actions;

  @override
  Widget build(BuildContext context) {
    final a = announcement;
    final onAdd = actions.onAddToSchedule;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AnnouncementAppBar(
        isBookmarked: a.isBookmarked,
        onBack: actions.onBack,
        onShare: actions.onShare,
        onBookmarkChanged: actions.onBookmarkChanged,
      ),
      bottomNavigationBar: a.isSchedulable
          ? AddToScheduleBar(onPressed: onAdd == null ? null : () => onAdd(a))
          : null,
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
            sliver: SliverToBoxAdapter(child: AnnouncementHeader(announcement: a)),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 0),
            sliver: SliverList.separated(
              itemCount: a.paragraphs.length,
              separatorBuilder: (_, __) => SizedBox(height: 14.h),
              itemBuilder: (_, i) => AnnouncementParagraphView(paragraph: a.paragraphs[i]),
            ),
          ),
          if (a.keyDates.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 0),
              sliver: SliverToBoxAdapter(
                child: RepaintBoundary(child: KeyDatesCard(items: a.keyDates)),
              ),
            ),
          if (a.attachments.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              sliver: SliverList.separated(
                itemCount: a.attachments.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (_, i) => RepaintBoundary(
                  child: AttachmentCard(attachment: a.attachments[i], onDownload: actions.onDownload),
                ),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      ),
    );
  }
}
