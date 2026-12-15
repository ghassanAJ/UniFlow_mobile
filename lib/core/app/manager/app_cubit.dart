import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/core/network/app_dio.dart';
import 'package:uniflow/feature/Auth/data/model/user_model.dart';
import 'package:uniflow/feature/Auth/data/source/local/auth_local_data_source.dart';

import 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit(this.local, {this.appDio}) : super(const AppState());

  final AuthLocalDataSource local;
  final AppDio? appDio;

  /// استرجاع التوكن والمستخدم من التخزين — وعند وجود جلسة يضيف التوكن لـ [AppDio].
  Future<void> loadUser() async {
    emit(state.copyWith(isLoading: true));
    final token = await local.getDataUser();
    final user = await local.getUserInCach();
    log('token loaded: ${token != null && token.isNotEmpty}');

    _syncTokenToDio(token);

    emit(
      AppState(
        token: token,
        user: user,
        isLoading: false,
        isInitialized: true,
      ),
    );
  }

  /// حفظ المستخدم والتوكن بعد تسجيل الدخول.
  Future<void> saveUser({
    required UserDataModel user,
    required String token,
  }) async {
    await local.cacheDataUser(token);
    await local.saveUserInCach(user);
    _syncTokenToDio(token);
    emit(state.copyWith(user: user, token: token, isInitialized: true));
  }

  /// تحديث بيانات المستخدم فقط دون المساس بالتوكن.
  Future<void> updateUser(UserDataModel user) async {
    await local.saveUserInCach(user);
    emit(state.copyWith(user: user));
  }

  /// مسح الجلسة محلياً. طلب POST /logout يتم قبلها من [LogoutCubit].
  /// مسار 401 يستخدم هذا المسار فقط حتى لا يعيد طلب الخروج.
  Future<void> logout() async {
    await local.clearUserData();
    appDio?.clearTokenFromHeader();
    emit(const AppState(isInitialized: true));
  }

  void _syncTokenToDio(String? token) {
    final dio = appDio;
    if (dio == null) return;
    if (token != null && token.isNotEmpty) {
      dio.addTokenToHeader(token);
    } else {
      dio.clearTokenFromHeader();
    }
  }
}
