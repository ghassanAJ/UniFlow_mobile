import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_skeleton.dart';

class CoursesListSkeleton extends StatelessWidget {
  const CoursesListSkeleton({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AppSkeletonizer(
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
        itemCount: itemCount,
        separatorBuilder: (_, __) => SizedBox(height: 16.h),
        itemBuilder: (_, __) => const _CourseSkeletonCard(),
      ),
    );
  }
}

class HomeCoursesSkeleton extends StatelessWidget {
  const HomeCoursesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: AppSkeletonizer(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: 3,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, __) => const SizedBox(
            width: 190,
            child: _CourseSkeletonCard(compact: true),
          ),
        ),
      ),
    );
  }
}

class CourseDetailsSkeleton extends StatelessWidget {
  const CourseDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: AppSkeletonizer(
          child: ListView(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
            children: [
              Container(
                height: 220.h,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(20.r),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Course category label',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8.h),
              Text(
                'Course title placeholder goes here',
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 12.h),
              Text(
                'Instructor name placeholder',
                style: TextStyle(fontSize: 14.sp),
              ),
              SizedBox(height: 20.h),
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) SizedBox(height: 10.h),
                Container(
                  height: 72.h,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundWhiteWidget,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.borderBrand),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseSkeletonCard extends StatelessWidget {
  const _CourseSkeletonCard({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.borderBrand),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: compact ? 110.h : 160.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'COURSE CATEGORY',
            style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6.h),
          Text(
            'Course title placeholder text line',
            maxLines: 2,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 8.h),
          Text(
            'Faculty name placeholder',
            style: TextStyle(fontSize: 11.sp),
          ),
        ],
      ),
    );
  }
}
