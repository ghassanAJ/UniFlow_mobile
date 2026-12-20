import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/design/app_skeleton.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

import '../../data/repositories/hive_planner_repository.dart';
import '../../data/repositories/planner_repository.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/planner_state.dart';
import '../widget/agenda_header.dart';
import '../widget/agenda_sliver.dart';
import '../widget/focus_goal_card.dart';
import '../widget/planner_header.dart';
import '../widget/schedule_title_row.dart';
import '../widget/term_streak_row.dart';
import '../../data/models/study_task.dart';
import '../widget/scheduled_task_card.dart';
import '../widget/week_strip.dart';
import '../widget/weekly_review_card.dart';

/// شاشة Study Schedule. البيانات والمخطط المحلي في Hive، من دون باك.
/// الـ nav السفلي مش هون — الـ AppShell مسؤول عنه. [bottomSpace] لترك مساحة تحته.
class PlannerScreen extends StatelessWidget {
  const PlannerScreen({
    super.key,
    this.repository,
    this.aiRepository,
    this.onFilter,
    this.onProfile,
    this.onBack,
    this.bottomSpace = 24,
  });

  final PlannerRepository? repository;
  final PlannerAiRepository? aiRepository;
  final VoidCallback? onFilter;
  final VoidCallback? onProfile;
  final VoidCallback? onBack;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PlannerCubit(
        repository: repository ?? di<PlannerRepository>(),
        aiRepository: aiRepository ?? di<PlannerAiRepository>(),
      )..load(),
      child: _PlannerView(
        onFilter: onFilter,
        onProfile: onProfile,
        onBack: onBack,
        bottomSpace: bottomSpace,
      ),
    );
  }
}

class _PlannerView extends StatelessWidget {
  const _PlannerView({this.onFilter, this.onProfile, this.onBack, required this.bottomSpace});

  final VoidCallback? onFilter;
  final VoidCallback? onProfile;
  final VoidCallback? onBack;
  final double bottomSpace;

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlannerCubit, PlannerState>(
      // أحداث لمرة وحدة → SnackBar (مع Undo بعد الحذف)
      listenWhen: (p, c) => c.event != null && c.event?.id != p.event?.id,
      listener: (context, state) {
        final e = state.event!;
        final cubit = context.read<PlannerCubit>();
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(e.message),
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: e.kind == PlannerEventKind.undo ? 4 : 2),
              action: e.kind == PlannerEventKind.undo
                  ? SnackBarAction(label: 'Undo', onPressed: cubit.undoDelete)
                  : null,
            ),
          );
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundPrimary,
        body: SafeArea(
          bottom: false,
          child: BlocSelector<PlannerCubit, PlannerState, PlannerStatus>(
            selector: (s) => s.status,
            builder: (context, status) {
              switch (status) {
                case PlannerStatus.loading:
                  return AppSkeletonizer(
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
                      children: [
                        for (var i = 0; i < 3; i++) ...[
                          if (i > 0) SizedBox(height: 12.h),
                          ScheduledTaskCard(
                            task: StudyTask(
                              id: '$i',
                              title: 'Study session',
                              date: DateTime.now(),
                              startMinutes: 14 * 60,
                              durationMin: 45,
                              course: 'Course name',
                            ),
                            onStart: () {},
                          ),
                        ],
                      ],
                    ),
                  );
                case PlannerStatus.failure:
                  return _LoadError(onRetry: () => context.read<PlannerCubit>().load());
                case PlannerStatus.ready:
                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: PlannerHeader(onFilter: onFilter, onProfile: onProfile, onBack: onBack),
                      ),
                      const SliverToBoxAdapter(child: TermStreakRow()),
                      const SliverToBoxAdapter(child: ScheduleTitleRow()),
                      SliverToBoxAdapter(child: SizedBox(height: 12.h)),
                      const SliverToBoxAdapter(child: WeekStrip()),
                      SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                      const SliverToBoxAdapter(child: WeeklyReviewCard()),
                      SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                      const SliverToBoxAdapter(child: FocusGoalCard()),
                      const SliverToBoxAdapter(child: AgendaHeader()),
                      const AgendaSliver(),
                      SliverToBoxAdapter(child: SizedBox(height: bottomSpace.h)),
                    ],
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline_rounded, size: 40.sp, color: AppColors.textRed),
          SizedBox(height: 10.h),
          Text(
            'Couldn’t load your schedule',
            style: AppTextStyles.s14w600.copyWith(color: AppColors.textBlack),
          ),
          SizedBox(height: 12.h),
          OutlinedButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
