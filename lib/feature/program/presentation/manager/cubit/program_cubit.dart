import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/program/data/source/remote/program_remote_data_source.dart';
import 'package:uniflow/feature/program/presentation/manager/cubit/program_state.dart';

class ProgramCubit extends Cubit<ProgramState> {
  ProgramCubit({required this.remoteDataSource})
    : super(const ProgramState.initial());

  final ProgramRemoteDataSource remoteDataSource;

  Future<void> addCourse({
    required int studentUserId,
    required int courseId,
    required int semester,
  }) async {
    emit(const ProgramState.loading());

    final result = await remoteDataSource.addCourse(
      studentUserId: studentUserId,
      courseId: courseId,
      semester: semester,
    );

    result.fold(
      (failure) => emit(ProgramState.error(failure.message)),
      (data) => emit(
        ProgramState.success(
          data.message?.trim().isNotEmpty == true
              ? data.message!.trim()
              : 'Course added to your program',
        ),
      ),
    );
  }
}
