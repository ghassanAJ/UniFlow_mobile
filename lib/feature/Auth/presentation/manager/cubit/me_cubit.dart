import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/Auth/data/source/remote/session_remote_data_source.dart';
import 'package:uniflow/feature/Auth/presentation/manager/cubit/me_state.dart';

class MeCubit extends Cubit<MeState> {
  MeCubit({required this.remoteDataSource}) : super(const MeState.initial());

  final SessionRemoteDataSource remoteDataSource;

  Future<void> getMe() async {
    emit(const MeState.loading());

    final result = await remoteDataSource.getMe();

    result.fold(
      (failure) => emit(MeState.error(failure.message)),
      (user) => emit(MeState.success(user)),
    );
  }
}
