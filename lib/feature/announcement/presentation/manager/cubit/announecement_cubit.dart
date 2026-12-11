import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/announcement/data/source/remote/announecent_remote_data_source.dart';
import 'package:uniflow/feature/announcement/presentation/manager/cubit/announecement_state.dart';

class AnnounecementCubit extends Cubit<AnnounecementState> {
  final AnnounecentRemoteDataSource remoteDataSource;

  AnnounecementCubit({required this.remoteDataSource})
    : super(AnnounecementState.initial());

  void getAnnounecementData() async {
    var result = await remoteDataSource.getAnnounecementData();
    result.fold((failure) {
      emit(AnnounecementState.error(failure.message));
    }, (response) {
      emit(AnnounecementState.success(response.body));
    });
  }
}
