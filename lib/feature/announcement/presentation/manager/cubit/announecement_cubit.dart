import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';
import 'package:uniflow/feature/announcement/data/source/remote/announecent_remote_data_source.dart';
import 'package:uniflow/feature/announcement/presentation/manager/cubit/announecement_state.dart';

class AnnounecementCubit extends Cubit<AnnounecementState> {
  final AnnounecentRemoteDataSource remoteDataSource;

  AnnounecementCubit({required this.remoteDataSource})
    : super(const AnnounecementState.initial());

  Future<void> getAnnounecementData() async {
    emit(const AnnounecementState.loading());
    final result = await remoteDataSource.getAnnounecementData();
    result.fold(
      (failure) => emit(AnnounecementState.error(failure.message)),
      (response) {
        final body = response.body;
        final data = body is List
            ? body.whereType<AnnounecementModelResponse>().toList()
            : <AnnounecementModelResponse>[];
        emit(AnnounecementState.success(data));
      },
    );
  }
}
