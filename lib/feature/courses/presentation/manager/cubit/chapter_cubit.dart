import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/courses/data/source/remote/chapters_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/chapter_state.dart';

class ChapterCubit extends Cubit<ChapterState> {
  ChapterCubit({required this.remoteDataSource})
      : super(const ChapterState.initial());

  final ChaptersRemoteDataSource remoteDataSource;

  Future<void> getChapters(int courseId) async {
    emit(const ChapterState.loading());

    final result = await remoteDataSource.getChapters(courseId);

    result.fold(
      (failure) => emit(ChapterState.error(failure.message)),
      (chapters) => emit(ChapterState.success(chapters)),
    );
  }
}
