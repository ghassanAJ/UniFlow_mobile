import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/design/design_system.dart';

/// Segmented tabs — يغيّر المحتوى عبر [onChanged] (مش مسؤول عن رسم قائمة الـ chapters).
class CourseDetailsTabs extends StatelessWidget {
  const CourseDetailsTabs({
    super.key,
    required this.index,
    required this.onChanged,
    this.labels = const ['Chapter', 'About', 'Reviews'],
  });

  final int index;
  final ValueChanged<int> onChanged;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg.w,
        AppSpacing.md.h,
        AppSpacing.lg.w,
        AppSpacing.sm.h,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceMuted,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xs.r),
          child: Row(
            children: [
              for (var i = 0; i < labels.length; i++)
                Expanded(
                  child: _TabChip(
                    label: labels[i],
                    selected: index == i,
                    onTap: () => onChanged(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;

    return Material(
      color: selected ? colors.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd.r),
        child: SizedBox(
          height: 40.h,
          child: Center(
            child: Text(
              label,
              style: context.ds.typography.label.copyWith(
                fontWeight: FontWeight.w700,
                color: selected ? colors.onPrimary : colors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
