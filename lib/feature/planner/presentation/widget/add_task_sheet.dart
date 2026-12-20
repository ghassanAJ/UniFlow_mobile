import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../../data/models/study_task.dart';
import '../../data/utils/planner_dates.dart';
import '../cubit/planner_cubit.dart';
import '../cubit/task_form_cubit.dart';
import '../utils/planner_format.dart';
import '../utils/planner_icons.dart';

/// إضافة مهمة جديدة (زر Plan) أو تعديل مهمة موجودة (ضغط مطوّل على الكرت).
/// حالة النموذج بـ TaskFormCubit (النوع/التاريخ/الوقت/المدة/العاجل)، والنصوص بـ controllers.
class AddTaskSheet extends StatelessWidget {
  const AddTaskSheet({super.key, this.initial});

  final StudyTask? initial;

  static Future<void> show(BuildContext context, {StudyTask? initial}) {
    final planner = context.read<PlannerCubit>();
    final today = dateOnly(planner.state.today);
    final selected = dateOnly(planner.state.selectedDay);
    final defaultDate = initial == null && selected.isBefore(today) ? today : selected;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.backgroundWhiteWidget,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28.r))),
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: planner),
          BlocProvider(
            create: (_) => TaskFormCubit(initial: initial, defaultDate: defaultDate),
          ),
        ],
        child: AddTaskSheet(initial: initial),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => _AddTaskForm(initial: initial);
}

class _AddTaskForm extends StatefulWidget {
  const _AddTaskForm({this.initial});

  final StudyTask? initial;

  @override
  State<_AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<_AddTaskForm> {
  late final TextEditingController _title = TextEditingController(text: widget.initial?.title ?? '');
  late final TextEditingController _course = TextEditingController(text: widget.initial?.course ?? '');
  late final TextEditingController _notes =
      TextEditingController(text: widget.initial?.description ?? '');
  late final List<String> _knownCourses;

  bool get _isEdit => widget.initial != null;

  int? _dueFor(TaskFormState form) {
    if (form.type == TaskType.exam) return form.startMinutes;
    if (form.type == TaskType.quiz || form.type == TaskType.assignment) return 23 * 60 + 59;
    return null;
  }

  @override
  void initState() {
    super.initState();
    final set = <String>{
      for (final t in context.read<PlannerCubit>().state.tasks)
        if (t.course != null && t.course!.isNotEmpty) t.course!,
    };
    _knownCourses = set.toList()..sort();
  }

  @override
  void dispose() {
    _title.dispose();
    _course.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDate(TaskFormState s) async {
    final today = dateOnly(DateTime.now());
    final initialDate = s.date.isBefore(today) ? today : s.date;
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) context.read<TaskFormCubit>().setDate(picked);
  }

  Future<void> _pickTime(TaskFormState s) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: (s.startMinutes ~/ 60) % 24, minute: s.startMinutes % 60),
    );
    if (picked != null && mounted) {
      context.read<TaskFormCubit>().setStart(picked.hour * 60 + picked.minute);
    }
  }

  void _save() {
    final form = context.read<TaskFormCubit>();
    form.markSubmitted();
    final title = _title.text.trim();
    if (title.isEmpty) return;

    final s = form.state;
    final planner = context.read<PlannerCubit>();
    final initial = widget.initial;

    if (initial == null) {
      final added = planner.addTask(
        title: title,
        date: s.date,
        startMinutes: s.startMinutes,
        durationMin: s.durationMin,
        course: _course.text,
        description: _notes.text,
        type: s.type,
        isUrgent: s.isUrgent,
        dueMinutes: _dueFor(s),
      );
      if (!added || !mounted) return;
    } else {
      final course = _course.text.trim();
      final due = _dueFor(s);
      final updated = planner.updateTask(initial.copyWith(
        title: title,
        date: s.date,
        startMinutes: s.startMinutes,
        durationMin: s.durationMin,
        course: course.isEmpty ? null : course,
        clearCourse: course.isEmpty,
        description: _notes.text.trim(),
        type: s.type,
        isUrgent: s.isUrgent,
        dueMinutes: due,
        clearDue: due == null,
      ));
      if (!updated || !mounted) return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
        child: BlocBuilder<TaskFormCubit, TaskFormState>(
          builder: (context, s) {
            final form = context.read<TaskFormCubit>();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.borderBrand,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  _isEdit ? 'Edit task' : 'Plan a session',
                  style: AppTextStyles.s18w600.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.textBlack,
                  ),
                ),
                SizedBox(height: 16.h),
                const _Label('Title'),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _title,
                  builder: (context, value, _) => _Field(
                    controller: _title,
                    hint: 'e.g. Review chapter 3',
                    autofocus: !_isEdit,
                    errorText: s.submitted && value.text.trim().isEmpty ? 'Please enter a title' : null,
                  ),
                ),
                SizedBox(height: 14.h),
                const _Label('Type'),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final t in TaskType.values)
                      _Choice(
                        label: taskTypeLabel(t),
                        icon: taskTypeIcon(t),
                        selected: s.type == t,
                        onTap: () => form.setType(t),
                      ),
                  ],
                ),
                SizedBox(height: 14.h),
                const _Label('Course (optional)'),
                _Field(
                  controller: _course,
                  hint: 'e.g. ARCH 302',
                  onChanged: form.setCourse,
                ),
                if (_knownCourses.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 6.h,
                    children: [
                      for (final c in _knownCourses)
                        _Choice(
                          label: c,
                          selected: s.course == c,
                          onTap: () {
                            _course.text = c;
                            form.setCourse(c);
                          },
                        ),
                    ],
                  ),
                ],
                SizedBox(height: 14.h),
                Row(
                  children: [
                    Expanded(
                      child: _PickerTile(
                        icon: Icons.calendar_today_outlined,
                        label: 'Date',
                        value: shortDate(s.date),
                        onTap: () => _pickDate(s),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: _PickerTile(
                        icon: Icons.schedule_rounded,
                        label: 'Starts',
                        value: formatTime(s.startMinutes),
                        onTap: () => _pickTime(s),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                const _Label('Duration'),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final d in TaskFormCubit.durations)
                      _Choice(
                        label: formatDuration(d),
                        selected: s.durationMin == d,
                        onTap: () => form.setDuration(d),
                      ),
                  ],
                ),
                SizedBox(height: 8.h),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: s.isUrgent,
                  onChanged: form.setUrgent,
                  activeColor: AppColors.primaryDark,
                  title: Text(
                    'Mark as urgent',
                    style: AppTextStyles.s14w600.copyWith(color: AppColors.textBlack),
                  ),
                  subtitle: Text(
                    'Urgent tasks are pinned to the top of the day.',
                    style: AppTextStyles.s12w400.copyWith(color: AppColors.textGrey),
                  ),
                ),
                const _Label('Notes (optional)'),
                _Field(controller: _notes, hint: 'What should you cover?', maxLines: 3),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48.h,
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.textGrey,
                            backgroundColor: AppColors.ligthGray,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
                            textStyle: AppTextStyles.s14w600,
                          ),
                          child: const Text('Cancel'),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        height: 48.h,
                        child: ElevatedButton(
                          onPressed: _save,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryDark,
                            foregroundColor: AppColors.textWhite,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
                            textStyle: AppTextStyles.s14w600,
                          ),
                          child: Text(_isEdit ? 'Save changes' : 'Add to schedule'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: AppTextStyles.s12w400.copyWith(
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textGrey,
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.autofocus = false,
    this.errorText,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final bool autofocus;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      maxLines: maxLines,
      onChanged: onChanged,
      textCapitalization: TextCapitalization.sentences,
      cursorColor: AppColors.primary,
      style: AppTextStyles.s14w400.copyWith(color: AppColors.textBlack),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: AppColors.ligthGray,
        hintText: hint,
        hintStyle: AppTextStyles.s14w400.copyWith(color: AppColors.textGrey),
        errorText: errorText,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.textRed),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryDark : AppColors.ligthGray,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14.sp, color: selected ? AppColors.textWhite : AppColors.textGrey),
              SizedBox(width: 5.w),
            ],
            Text(
              label,
              style: AppTextStyles.s12w400.copyWith(
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.textWhite : AppColors.textBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.ligthGray,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18.sp, color: AppColors.primaryDark),
            SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.s12w400.copyWith(fontSize: 9.5.sp, color: AppColors.textGrey),
                ),
                Text(
                  value,
                  style: AppTextStyles.s14w600.copyWith(color: AppColors.textBlack),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
