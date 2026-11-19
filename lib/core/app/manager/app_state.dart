import 'package:uniflow/feature/Auth/data/model/user_model.dart';

class AppState {
  final UserDataModel? user;
  final String? token;

  /// true أثناء قراءة البيانات من التخزين (مفيد لشاشة Splash)
  final bool isLoading;

  /// true بعد أول محاولة قراءة من التخزين (حتى لو لم يوجد مستخدم)
  final bool isInitialized;

  const AppState({
    this.user,
    this.token,
    this.isLoading = false,
    this.isInitialized = false,
  });

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  AppState copyWith({
    UserDataModel? user,
    String? token,
    bool? isLoading,
    bool? isInitialized,
  }) {
    return AppState(
      user: user ?? this.user,
      token: token ?? this.token,
      isLoading: isLoading ?? this.isLoading,
      isInitialized: isInitialized ?? this.isInitialized,
    );
  }
}