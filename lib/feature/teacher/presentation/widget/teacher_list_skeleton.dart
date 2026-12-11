import 'package:flutter/material.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/design/design_system.dart';

/// Skeleton لقائمة المعلّمين أثناء التحميل.
class TeacherListSkeleton extends StatelessWidget {
  const TeacherListSkeleton({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AppSkeletonizer(
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          0,
          AppSpacing.screenHorizontal,
          AppSpacing.xl,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.lg),
        itemBuilder: (_, __) => const _TeacherSkeletonCard(),
      ),
    );
  }
}

class _TeacherSkeletonCard extends StatelessWidget {
  const _TeacherSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return const DsCard(
      variant: DsCardVariant.filled,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DsAvatar(size: AvatarSize.lg, initials: 'TN'),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DsText(
                      'Teacher Name Placeholder',
                      role: DsTextRole.titleSmall,
                    ),
                    SizedBox(height: AppSpacing.xxs),
                    DsText('teacher role text', role: DsTextRole.caption),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.sm,
            children: [
              DsChip(label: '3 Course', icon: Icons.book_rounded),
              DsChip(label: 'ID 2001', icon: Icons.badge_outlined),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          DsText(
            'teacher@uniflow.test',
            role: DsTextRole.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
