import 'package:flutter/material.dart';
import 'package:uniflow/core/color/app_colors.dart';

/// زر الحفظ: الحالة بـ ValueNotifier → بيرسم الأيقونة بس (مش الـ AppBar ولا الشاشة).
class BookmarkAction extends StatefulWidget {
  const BookmarkAction({super.key, this.initial = false, this.onChanged});

  final bool initial;
  final ValueChanged<bool>? onChanged;

  @override
  State<BookmarkAction> createState() => _BookmarkActionState();
}

class _BookmarkActionState extends State<BookmarkAction> {
  late final ValueNotifier<bool> _saved = ValueNotifier(widget.initial);

  @override
  void dispose() {
    _saved.dispose();
    super.dispose();
  }

  void _toggle() {
    _saved.value = !_saved.value;
    widget.onChanged?.call(_saved.value);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _saved,
      builder: (context, saved, _) => IconButton(
        onPressed: _toggle,
        tooltip: saved ? 'Remove bookmark' : 'Bookmark',
        icon: Icon(
          saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          color: saved ? AppColors.primary : AppColors.textBlack,
        ),
      ),
    );
  }
}
