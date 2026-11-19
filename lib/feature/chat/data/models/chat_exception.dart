/// نوع الخطأ — الـ UI بيقرر شو يعمل حسب النوع (مثلاً unauthorized → تسجيل دخول).
enum ChatErrorKind {
  unauthorized,
  forbidden,
  aiUnavailable,
  timeout,
  network,
  server,
  unknown,
}

class ChatException implements Exception {
  const ChatException(this.kind, this.message, {this.statusCode});

  final ChatErrorKind kind;
  final String message;
  final int? statusCode;

  /// يحوّل كود HTTP (أو كود حدث error بالـ SSE) لنوع خطأ.
  factory ChatException.fromStatus(int status, [String? detail]) {
    final ChatErrorKind kind;
    if (status == 401) {
      kind = ChatErrorKind.unauthorized;
    } else if (status == 403) {
      kind = ChatErrorKind.forbidden;
    } else if (status == 503) {
      kind = ChatErrorKind.aiUnavailable;
    } else if (status == 504 || status == 408) {
      kind = ChatErrorKind.timeout;
    } else if (status >= 500) {
      kind = ChatErrorKind.server;
    } else {
      kind = ChatErrorKind.unknown;
    }
    return ChatException(kind, _fallback(kind, detail), statusCode: status);
  }

  const ChatException.network()
    : kind = ChatErrorKind.network,
      message = 'Can’t reach the server. Check your connection and try again.',
      statusCode = null;

  const ChatException.timeout()
    : kind = ChatErrorKind.timeout,
      message = 'The tutor took too long to answer. Please try again.',
      statusCode = null;

  const ChatException.unknown()
    : kind = ChatErrorKind.unknown,
      message = 'Something went wrong. Please try again.',
      statusCode = null;

  static String _fallback(ChatErrorKind kind, String? detail) {
    if (detail != null && detail.trim().isNotEmpty) return detail.trim();
    switch (kind) {
      case ChatErrorKind.unauthorized:
        return 'Your session expired. Please sign in again.';
      case ChatErrorKind.forbidden:
        return 'You don’t have access to this course.';
      case ChatErrorKind.aiUnavailable:
        return 'The AI tutor is unavailable right now.';
      case ChatErrorKind.timeout:
        return 'The tutor took too long to answer. Please try again.';
      case ChatErrorKind.network:
        return 'Can’t reach the server. Check your connection and try again.';
      case ChatErrorKind.server:
      case ChatErrorKind.unknown:
        return 'Something went wrong. Please try again.';
    }
  }

  @override
  String toString() => 'ChatException($kind, $statusCode): $message';
}
