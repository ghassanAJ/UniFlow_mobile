import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';

enum DownloadStatus { idle, downloading, done, failed }

/// زر تنزيل دائري: idle → جاري → تم / فشل. الحالة بـ ValueNotifier (الزر لحاله بينرسم).
class DownloadButton extends StatefulWidget {
  const DownloadButton({super.key, this.onDownload});

  /// رجّع true عند النجاح.
  final Future<bool> Function()? onDownload;

  @override
  State<DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<DownloadButton> {
  final _status = ValueNotifier(DownloadStatus.idle);

  @override
  void dispose() {
    _status.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (_status.value == DownloadStatus.downloading) return;
    _status.value = DownloadStatus.downloading;
    try {
      final ok = await (widget.onDownload?.call() ?? Future.value(true));
      if (!mounted) return;
      _status.value = ok ? DownloadStatus.done : DownloadStatus.failed;
    } catch (_) {
      if (!mounted) return;
      _status.value = DownloadStatus.failed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DownloadStatus>(
      valueListenable: _status,
      builder: (context, status, _) {
        final (icon, color) = switch (status) {
          DownloadStatus.idle => (Icons.download_rounded, AppColors.primaryDark),
          DownloadStatus.downloading => (null, AppColors.primaryDark),
          DownloadStatus.done => (Icons.check_rounded, AppColors.textGreen),
          DownloadStatus.failed => (Icons.refresh_rounded, AppColors.textRed),
        };
        return GestureDetector(
          onTap: _start,
          behavior: HitTestBehavior.opaque,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color.withAlpha(28), shape: BoxShape.circle),
            child: SizedBox(
              width: 42.r,
              height: 42.r,
              child: Center(
                child: icon == null
                    ? SizedBox(
                        width: 18.r,
                        height: 18.r,
                        child: CircularProgressIndicator(strokeWidth: 2.2, color: color),
                      )
                    : Icon(icon, size: 20.sp, color: color),
              ),
            ),
          ),
        );
      },
    );
  }
}
