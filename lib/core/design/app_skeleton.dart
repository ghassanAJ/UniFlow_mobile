import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// إعدادات Skeletonizer الفاتحة لكل التطبيق.
class AppSkeleton {
  AppSkeleton._();

  /// لون عظام فاتح (مو غامق).
  static const ShimmerEffect lightEffect = ShimmerEffect(
    baseColor: Color(0xFFEFEFF2),
    highlightColor: Color(0xFFFAFAFC),
    duration: Duration(milliseconds: 1400),
  );

  static const Color containersColor = Color(0xFFF6F6F8);

  static const SkeletonizerConfigData config = SkeletonizerConfigData(
    brightness: Brightness.light,
    effectResolver: appSkeletonEffectResolver,
    containersColor: containersColor,
    ignoreContainers: false,
    justifyMultiLineText: true,
  );
}

PaintingEffect appSkeletonEffectResolver(Brightness _) =>
    AppSkeleton.lightEffect;

/// Skeletonizer بألوان فاتحة موحّدة.
class AppSkeletonizer extends StatelessWidget {
  const AppSkeletonizer({
    super.key,
    required this.child,
    this.enabled = true,
  });

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: enabled,
      effect: AppSkeleton.lightEffect,
      containersColor: AppSkeleton.containersColor,
      child: child,
    );
  }
}
