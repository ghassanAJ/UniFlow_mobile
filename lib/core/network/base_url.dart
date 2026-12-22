class BaseUrl {
  /// لازم يكون IP الكمبيوتر الحالي على نفس شبكة الموبايل.
  /// شوفه بـ: ipconfig  →  IPv4 Address على Wi-Fi
  ///
  /// الآن (Wi-Fi): 192.168.1.5
  /// Hotspot من الموبايل غالباً: 172.20.10.2
  static const String host = 'http://192.168.1.114:8000';//172.20.10.2
  static const String baseURl = '$host/api';

  static final String login = '$baseURl/login';
  static final String logOut = '$baseURl/logout';
  static final String me = '$baseURl/me';
  static final String refresh = '$baseURl/refresh';

  // Courses — UniFlow BE (Sanctum)
  static final String courses = '$baseURl/courses';
  static String courseById(int id) => '$courses/$id';
  static String courseChapters(int id) => '$courses/$id/chapters';
  static String courseReviews(int id) => '$courses/$id/reviews';
  static final String myCourses = '$baseURl/my-courses';
  static String studentProgram(int studentUserId) =>
      '$baseURl/students/$studentUserId/program';

  // Chat + Quiz + Guidance — FastAPI (من محاضرات الطالب فقط)
  static final String chat = '$baseURl/chat';
  static final String quiz = '$baseURl/quiz';
  static final String quizSubmit = '$baseURl/quiz/submit';
  static final String guidanceImmediate = '$baseURl/guidance/immediate';
  static final String guidanceWeekly = '$baseURl/guidance/weekly';

  // Announcement — UniFlow BE (Sanctum)
  static final String announcement = '$baseURl/announcements';

  // Specializations — UniFlow BE (Sanctum)
  static final String specializations = '$baseURl/specializations';

  // Teachers — UniFlow BE (Sanctum)
  static final String teachers = '$baseURl/teachers';
  static String teacherById(int id) => '$teachers/$id';

  /// يحول روابط localhost/127.0.0.1 من الـ API لجهاز الموبايل على الشبكة.
  static String resolveMediaUrl(String? url) {
    final raw = url?.trim() ?? '';
    if (raw.isEmpty) return '';
    if (raw.startsWith('/')) return '$host$raw';

    final uri = Uri.tryParse(raw);
    if (uri == null || !uri.hasScheme) return raw;

    final mediaHost = uri.host.toLowerCase();
    if (mediaHost != 'localhost' && mediaHost != '127.0.0.1') return raw;

    final base = Uri.parse(host);
    return uri
        .replace(
          scheme: base.scheme,
          host: base.host,
          port: base.hasPort ? base.port : (base.scheme == 'https' ? 443 : 80),
        )
        .toString();
  }
}
