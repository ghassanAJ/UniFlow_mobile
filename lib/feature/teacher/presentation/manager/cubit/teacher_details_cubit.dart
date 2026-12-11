import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_details_state.dart';

class TeacherDetailsCubit extends Cubit<TeacherDetailsState> {
  TeacherDetailsCubit({required this.remoteDataSource})
      : super(const TeacherDetailsState.initial());

  final TeacherRemoteDataSource remoteDataSource;

  Future<void> getTeacherById(int id) async {
    emit(const TeacherDetailsState.loading());

    final result = await remoteDataSource.getTeacherById(id);

    result.fold(
      (failure) => emit(TeacherDetailsState.error(failure.message)),
      (teacher) => emit(TeacherDetailsState.success(teacher)),
    );
  }
}
