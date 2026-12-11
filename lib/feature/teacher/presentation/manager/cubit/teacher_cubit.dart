import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_state.dart';

class TeacherCubit extends Cubit<TeacherState> {
  TeacherCubit({required this.remoteDataSource})
      : super(const TeacherState.initial());

  final TeacherRemoteDataSource remoteDataSource;

  Future<void> getTeachers() async {
    emit(const TeacherState.loading());

    final result = await remoteDataSource.getTeachers();

    result.fold(
      (failure) => emit(TeacherState.error(failure.message)),
      (teachers) => emit(TeacherState.success(teachers)),
    );
  }
}
