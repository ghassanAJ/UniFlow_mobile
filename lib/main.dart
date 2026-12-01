import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/network/app_dio.dart';
import 'package:uniflow/core/router/app_router.dart';
import 'package:uniflow/core/services/storage/hive_boxes.dart';
import 'package:uniflow/core/themes/app_theme.dart';
import 'package:uniflow/feature/Auth/data/source/local/auth_local_data_source_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await HiveBoxes.open();

  const secureStorage = FlutterSecureStorage();
  final authLocal = AuthLocalDataSourceImpl(secureStorage: secureStorage);
  final appDio = AppDio();

  final appCubit = AppCubit(authLocal, appDio: appDio);
  // نحمّل الجلسة قبل runApp حتى يكون التوكن جاهز بـ Dio من أول طلب.
  await appCubit.loadUser();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AppDio>.value(value: appDio),
      ],
      child: BlocProvider.value(
        value: appCubit,
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          child: MyApp(router: buildRouter(appCubit)),
        ),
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
      builder: (context, child) => MaterialApp.router(
        theme: AppTheme.light,
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }
}
