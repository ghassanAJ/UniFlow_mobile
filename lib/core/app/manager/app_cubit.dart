import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/Auth/data/model/user_model.dart';
import 'package:uniflow/feature/Auth/data/source/local/auth_local_data_source.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  final AuthLocalDataSource local;

  AppCubit(this.local) : super(const AppState());

  /// استرجاع التوكن والمستخدم من التخزين الآمن (يُستدعى مرة عند تشغيل التطبيق).
  Future<void> loadUser() async {
    emit(state.copyWith(isLoading: true));
    final token = await local.getDataUser();
    final user = await local.getUserInCach();
    log('token: $token');
    emit(AppState(
      token: token,
      user: user,
      isLoading: false,
      isInitialized: true,
    ));
  }

  /// حفظ المستخدم والتوكن بعد تسجيل الدخول (في التخزين وفي الـ state).
  Future<void> saveUser({
    required UserDataModel user,
    required String token,
  }) async {
    await local.cacheDataUser(token);
    await local.saveUserInCach(user);
    emit(state.copyWith(user: user, token: token, isInitialized: true));
  }

  /// تحديث بيانات المستخدم فقط (مثلاً بعد تعديل البروفايل) دون المساس بالتوكن.
  Future<void> updateUser(UserDataModel user) async {
    await local.saveUserInCach(user);
    emit(state.copyWith(user: user));
  }

  /// تسجيل الخروج: مسح التخزين وتصفير الـ state.
  Future<void> logout() async {
    await local.clearUserData();
    emit(const AppState(isInitialized: true));
  }
}