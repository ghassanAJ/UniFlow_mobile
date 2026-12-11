import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/course_details_state.dart';

class CourseDetailsCubit extends Cubit<CourseDetailsState> {
  CourseDetailsCubit(this.dataSource) : super(const CourseDetailsState());

  final CoursesRemoteDataSource dataSource;

  Future<void> getCourseById(int id) async {
    emit(
      state.copyWith(
        status: CourseDetailsStatus.loading,
        error: null,
        chapters: const [],
        isChaptersLoading: false,
      ),
    );

    final result = await dataSource.getCourseById(id);

    result.fold(
      (failure) {
        log('course details failed: ${failure.message}', name: 'CourseDetails');
        emit(
          state.copyWith(
            status: CourseDetailsStatus.failure,
            error: failure.message,
          ),
        );
      },
      (data) {
        final chapters = data.course.chapters;
        log(
          'course #$id chapters=${chapters.length}',
          name: 'CourseDetails',
        );
        emit(
          state.copyWith(
            status: CourseDetailsStatus.success,
            course: data.course,
            chapters: data.course.chapters,
            error: null,
            isChaptersLoading: false,
          ),
        );
      },
    );
  }

  void clearError() => emit(state.copyWith(error: null));
}
