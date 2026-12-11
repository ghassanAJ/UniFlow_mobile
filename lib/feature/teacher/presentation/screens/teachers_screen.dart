import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uniflow/core/design/design_system.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/feature/teacher/data/models/teacher_model_response.dart';
import 'package:uniflow/feature/teacher/data/source/remote/teacher_remote_data_source.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_cubit.dart';
import 'package:uniflow/feature/teacher/presentation/manager/cubit/teacher_state.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teacher_list_skeleton.dart';
import 'package:uniflow/feature/teacher/presentation/widget/teachers_app_bar.dart';

class TeachersScreen extends StatelessWidget {
  const TeachersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeacherCubit(
        remoteDataSource: di<TeacherRemoteDataSource>(),
      )..getTeachers(),
      child: const _TeachersView(),
    );
  }
}

class _TeachersView extends StatelessWidget {
  const _TeachersView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.ds.colors.background,
      appBar: TeachersAppBar(
        onSearch: () {},
        onFilter: () {},
        onProfile: () {},
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.md,
              AppSpacing.screenHorizontal,
              AppSpacing.sm,
            ),
            child: DsSearchField(
              hint: 'Search teacher, subject, mentor...',
              trailing: DsIconButton(icon: Icons.tune_rounded),
            ),
          ),
          const DsChoiceBar(
            options: ['All', 'Design', 'Develpoment', 'Business'],
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          BlocBuilder<TeacherCubit, TeacherState>(
            builder: (context, state) {
              final count = state.maybeWhen(
                success: (data) => data.length,
                orElse: () => 0,
              );
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                child: DsSectionHeader(
                  title: 'Faculty & Mentors',
                  subtitle: 'Learn from vetted university teachers',
                  trailing: DsBadge(label: '$count Available'),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          const Expanded(child: _TeacherList()),
        ],
      ),
    );
  }
}

class _TeacherList extends StatelessWidget {
  const _TeacherList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherCubit, TeacherState>(
      builder: (context, state) {
        return state.when(
          initial: () => const TeacherListSkeleton(),
          loading: () => const TeacherListSkeleton(),
          error: (message) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DsText(
                    message,
                    role: DsTextRole.body,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed: () =>
                        context.read<TeacherCubit>().getTeachers(),
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
          ),
          success: (teachers) {
            if (teachers.isEmpty) {
              return const Center(
                child: DsText('No teachers yet', role: DsTextRole.body),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                0,
                AppSpacing.screenHorizontal,
                AppSpacing.xl,
              ),
              itemCount: teachers.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.lg),
              itemBuilder: (context, index) => _TeacherCard(
                teacher: teachers[index],
                onTap: () => context.push(
                  '/teachers/details/${teachers[index].id}',
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _TeacherCard extends StatelessWidget {
  const _TeacherCard({required this.teacher, this.onTap});

  final TeacherModelResponse teacher;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final coursesLabel = '${teacher.coursesCount ?? 0} Course';
    final subtitle = teacher.role?.trim().isNotEmpty == true
        ? teacher.role!
        : (teacher.email ?? 'Teacher');
    final initials = _initials(teacher.name);

    return DsCard(
      variant: DsCardVariant.filled,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DsAvatar(
                size: AvatarSize.lg,
                imageUrl: teacher.photo,
                initials: initials,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DsText(teacher.name, role: DsTextRole.titleSmall),
                    const SizedBox(height: AppSpacing.xxs),
                    DsText(subtitle, role: DsTextRole.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.sm,
            children: [
              DsChip(label: coursesLabel, icon: Icons.book_rounded),
              if (teacher.universityId != null)
                DsChip(
                  label: 'ID ${teacher.universityId}',
                  icon: Icons.badge_outlined,
                ),
            ],
          ),
          if (teacher.email != null) ...[
            const SizedBox(height: AppSpacing.md),
            DsText(
              teacher.email!,
              role: DsTextRole.caption,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length.clamp(0, 2)).toUpperCase();
    }
    return ('${parts.first[0]}${parts.last[0]}').toUpperCase();
  }
}
