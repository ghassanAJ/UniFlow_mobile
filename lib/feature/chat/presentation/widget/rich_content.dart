import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/content_block.dart';

/// يرسم بلوكات الجواب: فقرات، قوائم (بند بعنوان عريض)، ومعادلات.
/// البلوكات بتجي جاهزة من الـ Cubit — هون ما في أي parsing.
class RichContent extends StatelessWidget {
  const RichContent({super.key, required this.blocks});

  final List<ContentBlock> blocks;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[
          if (i > 0) SizedBox(height: 10.h),
          switch (blocks[i]) {
            ParagraphBlock b => _Paragraph(runs: b.runs),
            BulletsBlock b => _Bullets(block: b),
            FormulaBlock b => _Formula(block: b),
          },
        ],
      ],
    );
  }
}

TextStyle get _base => AppTextStyles.s14w400.copyWith(
  fontSize: 13.5.sp,
  height: 1.5,
  color: AppColors.textBlack,
);

TextSpan _span(TextRun r) {
  var style = const TextStyle();
  if (r.bold) style = style.copyWith(fontWeight: FontWeight.w700);
  if (r.highlight)
    style = style.copyWith(
      color: AppColors.primary,
      fontWeight: FontWeight.w800,
    );
  if (r.code) {
    style = style.copyWith(
      fontFamily: 'monospace',
      fontSize: 12.sp,
      backgroundColor: AppColors.ligthGray,
    );
  }
  return TextSpan(text: r.text, style: style);
}

class _Paragraph extends StatelessWidget {
  const _Paragraph({required this.runs});

  final List<TextRun> runs;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: [for (final r in runs) _span(r)]),
      style: _base,
    );
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets({required this.block});

  final BulletsBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundPrimary,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < block.items.length; i++) ...[
            if (i > 0) SizedBox(height: 10.h),
            _BulletRow(index: i, item: block.items[i], ordered: block.ordered),
          ],
        ],
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  const _BulletRow({
    required this.index,
    required this.item,
    required this.ordered,
  });

  final int index;
  final BulletItem item;
  final bool ordered;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 2.h),
          child: ordered
              ? Container(
                  width: 18.r,
                  height: 18.r,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: AppTextStyles.s12w400.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                )
              : Icon(
                  Icons.check_circle_outline_rounded,
                  size: 18.sp,
                  color: AppColors.primary,
                ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                for (final r in item.title) _span(r),
                if (item.title.isNotEmpty && item.body.isNotEmpty)
                  const TextSpan(text: ' '),
                for (final r in item.body) _span(r),
              ],
            ),
            style: _base.copyWith(fontSize: 13.sp),
          ),
        ),
      ],
    );
  }
}

class _Formula extends StatelessWidget {
  const _Formula({required this.block});

  final FormulaBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.ligthGray,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                block.code,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
            ),
          ),
          if (block.label != null) ...[
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.primary),
              ),
              child: Text(
                block.label!,
                style: AppTextStyles.s12w400.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
