import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_app_bar.dart';

/// Skeleton لشاشة تفاصيل المعلّم.
class TeacherDetailsSkeleton extends StatelessWidget {
  const TeacherDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: const TeacherAppBar(title: 'Teacher Profile'),
      body: AppSkeletonizer(
        child: ListView(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
          children: [
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: AppColors.borderBrand),
                color: AppColors.backgroundWhiteWidget,
              ),
              child: Column(
                children: [
                  CircleAvatar(radius: 48.r),
                  SizedBox(height: 12.h),
                  Text(
                    'Teacher Full Name',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Senior academic mentor title',
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _StatBox(label: 'Courses', value: '4'),
                      _StatBox(label: 'Students', value: '120'),
                      _StatBox(label: 'Rating', value: '4.9'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'Available Courses',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 12.h),
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) SizedBox(height: 12.h),
              Container(
                height: 110.h,
                decoration: BoxDecoration(
                  color: AppColors.backgroundWhiteWidget,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.borderBrand),
                ),
                padding: EdgeInsets.all(12.r),
                child: Row(
                  children: [
                    Container(
                      width: 90.w,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Course title placeholder text',
                            maxLines: 2,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'Department placeholder',
                            style: TextStyle(fontSize: 12.sp),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 4.h),
        Text(label, style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }
}
