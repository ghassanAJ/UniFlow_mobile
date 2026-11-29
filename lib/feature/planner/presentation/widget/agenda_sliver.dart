import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/study_task.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import 'empty_agenda.dart';
import 'task_item.dart';

/// قائمة مهام اليوم (Sliver lazy). بتراقب الـ agenda فقط → مؤقّت التركيز ما بيرسمها من جديد.
class AgendaSliver extends StatelessWidget {
  const AgendaSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlannerCubit, PlannerState, List<StudyTask>>(
      selector: (s) => s.agenda,
      builder: (context, agenda) {
        if (agenda.isEmpty) {
          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            sliver: const SliverToBoxAdapter(child: EmptyAgenda()),
          );
        }
        return SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          sliver: SliverList.builder(
            itemCount: agenda.length,
            itemBuilder: (context, i) => RepaintBoundary(
              child: TaskItem(key: ValueKey(agenda[i].id), task: agenda[i]),
            ),
          ),
        );
      },
    );
  }
}
