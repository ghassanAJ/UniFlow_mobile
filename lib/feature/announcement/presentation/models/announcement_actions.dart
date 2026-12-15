import 'package:flutter/foundation.dart';
import 'package:uniflow/feature/announcement/data/models/announcement_details.dart';

class AnnouncementActions {
  const AnnouncementActions({
    this.onBack,
    this.onShare,
    this.onBookmarkChanged,
    this.onAddToSchedule,
    this.onDownload,
  });

  final VoidCallback? onBack;
  final VoidCallback? onShare;
  final ValueChanged<bool>? onBookmarkChanged;

  /// رجّع true عند النجاح.
  final Future<bool> Function(AnnouncementDetails announcement)? onAddToSchedule;

  /// رجّع true عند النجاح.
  final Future<bool> Function(AnnouncementAttachment attachment)? onDownload;
}
