import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/feature/home/data/learning_progress_store.dart';
import 'package:uniflow/feature/home/data/model/learning_progress.dart';

class LearningProgressCubit extends Cubit<LearningProgress?> {
  LearningProgressCubit(this.store) : super(store.load());

  final LearningProgressStore store;

  Future<void> save(LearningProgress progress) async {
    emit(progress);
    await store.save(progress);
  }
}
