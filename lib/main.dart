import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/network/app_dio.dart';
import 'package:uniflow/core/router/app_router.dart';
import 'package:uniflow/core/router/app_routes.dart';
import 'package:uniflow/core/services/storage/hive_boxes.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/themes/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await HiveBoxes.open();
  await initDependencyInjection();

  final appCubit = di<AppCubit>();
  // نحمّل الجلسة قبل runApp حتى يكون التوكن جاهز بـ Dio من أول طلب.
  await appCubit.loadUser();
  final router = buildRouter(appCubit);

  // التوكن المحفوظ صار مرفوض من السيرفر → نمسح الجلسة ونرجع لتسجيل الدخول.
  di<AppDio>().onUnauthorized = () async {
    if (!appCubit.state.isLoggedIn) return;
    await appCubit.logout();
    router.go(AppRoutes.login);
  };

  runApp(
    BlocProvider.value(
      value: appCubit,
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        child: MyApp(router: router),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => SkeletonizerConfig(
        data: AppSkeleton.config,
        child: MaterialApp.router(
          theme: AppTheme.light,
          debugShowCheckedModeBanner: false,
          routerConfig: router,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
        ),
      ),
    );
  }
}
