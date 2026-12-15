import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';

enum _Status { idle, loading, done }

/// الشريط السفلي الثابت: [📅 Add Exam Dates to Schedule].
/// الحالة (تحميل / تمت الإضافة) بـ ValueNotifier — الزر لحاله بينرسم.
class AddToScheduleBar extends StatefulWidget {
  const AddToScheduleBar({
    super.key,
    this.label = 'Add Exam Dates to Schedule',
    this.doneLabel = 'Added to Schedule',
    this.onPressed,
  });

  final String label;
  final String doneLabel;

  /// رجّع true عند النجاح.
  final Future<bool> Function()? onPressed;

  @override
  State<AddToScheduleBar> createState() => _AddToScheduleBarState();
}

class _AddToScheduleBarState extends State<AddToScheduleBar> {
  final _status = ValueNotifier(_Status.idle);

  @override
  void dispose() {
    _status.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    if (_status.value != _Status.idle) return;
    final messenger = ScaffoldMessenger.of(context);
    _status.value = _Status.loading;

    var ok = false;
    try {
      ok = await (widget.onPressed?.call() ?? Future.value(true));
    } catch (_) {
      ok = false;
    }
    if (!mounted) return;

    _status.value = ok ? _Status.done : _Status.idle;
    if (!ok) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Couldn’t add the dates. Please try again.'),
          behavior: SnackBarBehavior.floating,
        ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.backgroundPrimary,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
          child: ValueListenableBuilder<_Status>(
            valueListenable: _status,
            builder: (context, status, _) {
              final done = status == _Status.done;
              return Material(
                color: Colors.transparent,
                child: Ink(
                  height: 54.h,
                  decoration: BoxDecoration(
                    color: done ? AppColors.textGreen : null,
                    gradient: done
                        ? null
                        : const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                    borderRadius: BorderRadius.circular(28.r),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(28.r),
                    onTap: status == _Status.idle ? _run : null,
                    child: Center(
                      child: status == _Status.loading
                          ? SizedBox(
                              width: 22.r,
                              height: 22.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2.4,
                                color: AppColors.textWhite,
                              ),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  done ? Icons.check_circle_outline_rounded : Icons.edit_calendar_outlined,
                                  size: 20.sp,
                                  color: AppColors.textWhite,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  done ? widget.doneLabel : widget.label,
                                  style: AppTextStyles.s14w600.copyWith(color: AppColors.textWhite),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
