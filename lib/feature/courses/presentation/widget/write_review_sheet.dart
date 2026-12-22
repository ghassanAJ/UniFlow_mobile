import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uniflow/core/design/design_system.dart';
import 'package:uniflow/feature/courses/data/models/course_review_response.dart';
import 'package:uniflow/feature/courses/presentation/manager/cubit/review_cubit.dart';

Future<void> showWriteReviewSheet(
  BuildContext context, {
  required int courseId,
  CourseReviewResponse? existing,
}) {
  final cubit = context.read<ReviewCubit>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _WriteReviewSheet(courseId: courseId, existing: existing),
    ),
  );
}

class _WriteReviewSheet extends StatefulWidget {
  const _WriteReviewSheet({required this.courseId, this.existing});

  final int courseId;
  final CourseReviewResponse? existing;

  @override
  State<_WriteReviewSheet> createState() => _WriteReviewSheetState();
}

class _WriteReviewSheetState extends State<_WriteReviewSheet> {
  late int _rating = widget.existing?.rating ?? 0;
  late final TextEditingController _message = TextEditingController(
    text: widget.existing?.message ?? '',
  );
  var _saving = false;
  String? _error;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final message = _message.text.trim();
    if (_rating < 1 || _rating > 5) {
      setState(() => _error = 'Choose a rating from 1 to 5');
      return;
    }
    if (message.isEmpty) {
      setState(() => _error = 'Write a short review');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    final error = await context.read<ReviewCubit>().submit(
      courseId: widget.courseId,
      rating: _rating,
      message: message,
      update: widget.existing != null,
    );

    if (!mounted) return;
    if (error != null) {
      setState(() {
        _saving = false;
        _error = error;
      });
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          widget.existing == null ? 'Review published' : 'Review updated',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DsText(
            widget.existing == null ? 'Write a review' : 'Update your review',
            role: DsTextRole.title,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (var star = 1; star <= 5; star++)
                IconButton(
                  onPressed: _saving
                      ? null
                      : () => setState(() => _rating = star),
                  icon: Icon(
                    star <= _rating
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: colors.accent,
                  ),
                ),
            ],
          ),
          TextField(
            controller: _message,
            enabled: !_saving,
            maxLines: 4,
            maxLength: 2000,
            decoration: const InputDecoration(
              hintText: 'Share your experience with this course',
              border: OutlineInputBorder(),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            DsText(_error!, role: DsTextRole.caption, color: colors.accent),
          ],
          const SizedBox(height: 12),
          DsButton(
            label: _saving ? 'Saving...' : 'Publish',
            expanded: true,
            onPressed: _saving ? null : _save,
          ),
        ],
      ),
    );
  }
}
