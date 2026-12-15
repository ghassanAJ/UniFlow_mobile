import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit({required this.remoteDataSource})
    : super(const LogoutState.initial());

  final SessionRemoteDataSource remoteDataSource;

  Future<void> logout() async {
    emit(const LogoutState.loading());

    final result = await remoteDataSource.logout();

    result.fold(
      (failure) => emit(LogoutState.error(failure.message)),
      (message) => emit(LogoutState.success(message)),
    );
  }
}