import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/courses/data/source/remote/courses_remote_data_source.dart';
import 'package:uniflow/feature/courses/presentation/manager/state/courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  CoursesCubit(this.dataSource) : super(const CoursesState());

  final CoursesRemoteDataSource dataSource;

  Future<void> getCourses() async {
    emit(state.copyWith(status: CoursesStatus.loading, error: null));

    final result = await dataSource.getCourses();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: CoursesStatus.failure,
            error: failure.message,
          ),
        );
      },
      (data) {
        final bookmarks = {
          for (final c in data.courses)
            if (c.enrolled == true) c.id.toString(),
        };
        emit(
          state.copyWith(
            status: CoursesStatus.success,
            courses: data.courses,
            error: null,
            bookmarked: {...state.bookmarked, ...bookmarks},
          ),
        );
      },
    );
  }

  void selectCategory(int index) {
    if (index == state.selectedCategory) return;
    emit(state.copyWith(selectedCategory: index));
  }

  void toggleBookmark(String courseId) {
    final next = Set<String>.from(state.bookmarked);
    next.contains(courseId) ? next.remove(courseId) : next.add(courseId);
    emit(state.copyWith(bookmarked: next));
  }

  void clearError() => emit(state.copyWith(error: null));
}
