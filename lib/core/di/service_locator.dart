import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/feature/home/data/learning_progress_store.dart';
import 'package:uniflow/feature/home/presentation/manager/learning_progress_cubit.dart';
import 'package:uniflow/core/network/api_general.dart';
import 'package:uniflow/core/network/app_dio.dart';
import 'package:uniflow/core/services/network/network_info_service.dart';
import 'package:uniflow/core/services/network/network_info_service_impl.dart';
import 'package:uniflow/feature/Auth/data/source/local/auth_local_data_source.dart';
import 'package:uniflow/feature/Auth/data/source/local/auth_local_data_source_impl.dart';
import 'package:uniflow/feature/Auth/data/source/remote/auth_remote_data_source_impl.dart';
import 'package:uniflow/feature/Auth/data/source/remote/auth_remote_data_sourse.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source_impl.dart';
import 'package:uniflow/feature/announcement/data/source/remote/annoumecement_remote_data_source_impl.dart';
import 'package:uniflow/feature/announcement/data/source/remote/announecent_remote_data_source.dart';
import 'package:uniflow/feature/chat/data/datasources/chat_remote_data_source.dart';
import 'package:uniflow/feature/chat/data/datasources/quiz_remote_data_source.dart';
import 'package:uniflow/feature/chat/data/repositories/chat_repository.dart';
import 'package:uniflow/feature/courses/data/source/remote/chapters_remote_data_source.dart';
import 'package:uniflow/feature/courses/data/source/remote/chapters_remote_data_source_impl.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source_impl.dart';
import 'package:uniflow/feature/courses/data/source/remote/review_remote_data_source.dart';
import 'package:uniflow/feature/courses/data/source/remote/review_remote_data_source_impl.dart';
import 'package:uniflow/feature/planner/data/repositories/hive_planner_repository.dart';
import 'package:uniflow/feature/program/data/source/remote/program_remote_data_source.dart';
import 'package:uniflow/feature/program/data/source/remote/program_remote_data_source_impl.dart';
import 'package:uniflow/feature/planner/data/repositories/planner_repository.dart';
import 'package:uniflow/feature/specialization/data/source/remote/specialization_remote_data_source.dart';
import 'package:uniflow/feature/specialization/data/source/remote/specialization_remote_data_source_impl.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source_impl.dart';

final di = GetIt.instance;
final connectivity = Connectivity();

Future<void> initDependencyInjection() async {
  _initNetworkDependencies();
  await _initStorageDependencies();
  _initCoreServicesDependencies();
  _initAuthDependencies();
  _initCourseDependencies();
  _initChatDependencies();
  _initPlannerDependencies();
  _initAppDependencies();
  _initAnnounecementDependencies();
  _initTeacherDependencies();
  _initSpecializationDependencies();
  _initProgramDependencies();
}

void _initNetworkDependencies() {
  di.registerLazySingleton<AppDio>(() => AppDio());
  di.registerLazySingleton<API>(() => API.fromAppDio(di<AppDio>()));
}

Future<void> _initStorageDependencies() async {
  di.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  final sharedPrefs = await SharedPreferences.getInstance();
  di.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
}

void _initCoreServicesDependencies() {
  di.registerLazySingleton<NetworkInfoService>(
    () => NetworkInfoServiceImpl(connectivity),
  );
}

void _initAuthDependencies() {
  di.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: di<FlutterSecureStorage>()),
  );

  di.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(api: di<API>()),
  );

  di.registerLazySingleton<SessionRemoteDataSource>(
    () => SessionRemoteDataSourceImpl(api: di<API>()),
  );
}

void _initCourseDependencies() {
  di.registerLazySingleton<CoursesRemoteDataSource>(
    () => CoursesRemoteDataSourceImpl(api: di<API>()),
  );
  di.registerLazySingleton<ChaptersRemoteDataSource>(
    () => ChaptersRemoteDataSourceImpl(api: di<API>()),
  );
  di.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(api: di<API>()),
  );
}

void _initChatDependencies() {
  di.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSource(dio: di<AppDio>().dio),
  );

  di.registerLazySingleton<QuizRemoteDataSource>(
    () => QuizRemoteDataSource(dio: di<AppDio>().dio),
  );

  di.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      di<ChatRemoteDataSource>(),
      di<QuizRemoteDataSource>(),
    ),
  );
}

void _initPlannerDependencies() {
  di.registerLazySingleton<PlannerRepository>(() => HivePlannerRepository());

  di.registerLazySingleton<PlannerAiRepository>(
    () => HivePlannerAiRepository(),
  );
}

void _initAppDependencies() {
  di.registerLazySingleton<AppCubit>(
    () => AppCubit(di<AuthLocalDataSource>(), appDio: di<AppDio>()),
  );
  di.registerLazySingleton<LearningProgressStore>(LearningProgressStore.new);
  di.registerLazySingleton<LearningProgressCubit>(
    () => LearningProgressCubit(di<LearningProgressStore>()),
  );
}

void _initAnnounecementDependencies() {
  di.registerLazySingleton<AnnounecentRemoteDataSource>(
    () => AnnoumecementRemoteDataSourceImpl(api: di<API>()),
  );
}

void _initTeacherDependencies() {
  di.registerLazySingleton<TeacherRemoteDataSource>(
    () => TeacherRemoteDataSourceImpl(api: di<API>()),
  );
}

void _initSpecializationDependencies() {
  di.registerLazySingleton<SpecializationRemoteDataSource>(
    () => SpecializationRemoteDataSourceImpl(api: di<API>()),
  );
}

void _initProgramDependencies() {
  di.registerLazySingleton<ProgramRemoteDataSource>(
    () => ProgramRemoteDataSourceImpl(api: di<API>()),
  );
}