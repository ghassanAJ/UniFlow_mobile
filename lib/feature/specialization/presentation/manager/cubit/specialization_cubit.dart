import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/specialization/data/source/remote/specialization_remote_data_source.dart';
import 'package:uniflow/feature/specialization/presentation/manager/cubit/specialization_state.dart';

class SpecializationCubit extends Cubit<SpecializationState> {
  SpecializationCubit({required this.remoteDataSource})
    : super(const SpecializationState.initial());

  final SpecializationRemoteDataSource remoteDataSource;

  Future<void> getSpecializations() async {
    emit(const SpecializationState.loading());

    final result = await remoteDataSource.getSpecializations();

    result.fold(
      (failure) => emit(SpecializationState.error(failure.message)),
      (items) => emit(SpecializationState.success(items)),
    );
  }
}
