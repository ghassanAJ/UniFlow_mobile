import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/core/app/manager/app_cubit.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/di/service_locator.dart';
import 'package:uniflow/feature/program/data/source/remote/program_remote_data_source.dart';
import 'package:uniflow/feature/program/presentation/manager/cubit/program_cubit.dart';
import 'package:uniflow/feature/program/presentation/manager/cubit/program_state.dart';

Future<void> showAddCourseToProgramSheet(
  BuildContext context, {
  required int courseId,
  bool alreadyEnrolled = false,
}) async {
  if (alreadyEnrolled) {
    _showMessage(context, 'This course is already in your program');
    return;
  }

  final studentId = context.read<AppCubit>().state.user?.id;
  if (studentId == null) {
    _showMessage(context, 'Sign in to add this course');
    return;
  }

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => BlocProvider(
      create: (_) => ProgramCubit(
        remoteDataSource: di<ProgramRemoteDataSource>(),
      ),
      child: _AddCourseSheet(studentId: studentId, courseId: courseId),
    ),
  );
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class _AddCourseSheet extends StatefulWidget {
  const _AddCourseSheet({required this.studentId, required this.courseId});

  final int studentId;
  final int courseId;

  @override
  State<_AddCourseSheet> createState() => _AddCourseSheetState();
}

class _AddCourseSheetState extends State<_AddCourseSheet> {
  int _semester = 1;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return BlocListener<ProgramCubit, ProgramState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (message) {
            final messenger = ScaffoldMessenger.of(context);
            Navigator.of(context).pop();
            messenger.showSnackBar(SnackBar(content: Text(message)));
          },
        );
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add to your program',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            const Text(
              'Choose the semester for this course',
              style: TextStyle(fontSize: 13, color: AppColors.textGrey),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var semester = 1; semester <= 12; semester++)
                  ChoiceChip(
                    label: Text('$semester'),
                    selected: _semester == semester,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: _semester == semester
                          ? Colors.white
                          : AppColors.textBlack,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: (_) => setState(() => _semester = semester),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            BlocBuilder<ProgramCubit, ProgramState>(
              builder: (context, state) {
                final loading = state.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );
                final error = state.maybeWhen(
                  error: (message) => message,
                  orElse: () => null,
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (error != null) ...[
                      Text(
                        error,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: loading
                          ? null
                          : () => context.read<ProgramCubit>().addCourse(
                              studentUserId: widget.studentId,
                              courseId: widget.courseId,
                              semester: _semester,
                            ),
                      child: Text(loading ? 'Adding...' : 'Add course'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
