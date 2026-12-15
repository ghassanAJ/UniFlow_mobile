import 'package:uniflow/core/network/base_url.dart';
import 'package:uniflow/feature/announcement/data/models/announecement_model_response.dart';

enum AnnouncementCategory {
  exams('Exams'),
  academic('Academic'),
  events('Events'),
  general('General');

  const AnnouncementCategory(this.label);

  final String label;

  static AnnouncementCategory fromText(String text) {
    final t = text.toLowerCase();
    if (t.contains('exam') || t.contains('امتحان') || t.contains('اختبار')) {
      return AnnouncementCategory.exams;
    }
    if (t.contains('event') || t.contains('فعالية') || t.contains('نشاط')) {
      return AnnouncementCategory.events;
    }
    if (t.contains('lecture') ||
        t.contains('course') ||
        t.contains('محاضرة') ||
        t.contains('مقرر')) {
      return AnnouncementCategory.academic;
    }
    return AnnouncementCategory.general;
  }
}

class AnnouncementPublisher {
  const AnnouncementPublisher({required this.name, required this.unit});

  final String name;
  final String unit;
}

class AnnouncementTextRun {
  const AnnouncementTextRun(this.text, {this.bold = false});

  final String text;
  final bool bold;
}

class AnnouncementParagraph {
  const AnnouncementParagraph(this.runs);

  /// يحوّل `**نص**` لأجزاء عريضة مرة وحدة وقت بناء الموديل.
  factory AnnouncementParagraph.parse(String text) {
    final runs = <AnnouncementTextRun>[];
    final parts = text.split('**');
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isEmpty) continue;
      runs.add(AnnouncementTextRun(parts[i], bold: i.isOdd));
    }
    return AnnouncementParagraph(runs);
  }

  final List<AnnouncementTextRun> runs;
}

class AnnouncementAttachment {
  const AnnouncementAttachment({
    required this.name,
    required this.sizeLabel,
    required this.typeLabel,
    this.url,
  });

  final String name;
  final String sizeLabel;
  final String typeLabel;
  final String? url;
}

class KeyDateItem {
  const KeyDateItem({
    required this.label,
    required this.value,
    this.highlighted = false,
  });

  final String label;
  final String value;
  final bool highlighted;
}

class AnnouncementDetails {
  const AnnouncementDetails({
    required this.id,
    required this.title,
    required this.category,
    required this.publishedAt,
    required this.publisher,
    this.imageUrl,
    this.paragraphs = const [],
    this.keyDates = const [],
    this.attachments = const [],
    this.isBookmarked = false,
    this.isSchedulable = false,
  });

  factory AnnouncementDetails.fromResponse(AnnounecementModelResponse r) {
    final paragraphs = r.description
        .split(RegExp(r'\n\s*\n|\r\n\s*\r\n'))
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .map(AnnouncementParagraph.parse)
        .toList();
    final image = BaseUrl.resolveMediaUrl(r.imageUrl);
    final category = AnnouncementCategory.fromText(
      '${r.title} ${r.description}',
    );

    return AnnouncementDetails(
      id: r.id,
      title: r.title,
      category: category,
      publishedAt: DateTime.tryParse(r.createdAt)?.toLocal() ?? DateTime.now(),
      publisher: const AnnouncementPublisher(
        name: 'UniFlow',
        unit: 'University Announcement',
      ),
      imageUrl: image.isEmpty ? null : image,
      paragraphs: paragraphs,
      isSchedulable: category == AnnouncementCategory.exams,
    );
  }

  final int id;
  final String title;
  final AnnouncementCategory category;
  final DateTime publishedAt;
  final AnnouncementPublisher publisher;
  final String? imageUrl;
  final List<AnnouncementParagraph> paragraphs;
  final List<KeyDateItem> keyDates;
  final List<AnnouncementAttachment> attachments;
  final bool isBookmarked;
  final bool isSchedulable;
}
