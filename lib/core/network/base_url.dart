class BaseUrl {
  /// لازم يكون IP الكمبيوتر الحالي على نفس شبكة الموبايل.
  /// شوفه بـ: ipconfig  →  IPv4 Address
  ///
  /// الآن: Wi-Fi = 192.168.1.3
  /// إذا رجعت Hotspot من الموبايل غالبًا يصير 172.20.10.2
  static const String baseURl = 'http://192.168.1.7:8000/api';

  static final String login = "$baseURl/login";
  static final String signUp = "$baseURl/auth/register";
  static final String logOut = "$baseURl/auth/logout";
  static final String verifyOtp = "$baseURl/auth/verify-otp";
  static final String verifyForgotPasswordOtp = "$baseURl/auth/forgot/verify";
  static final String resendOtp = "$baseURl/auth/resend-otp";

  // Chat + Quiz + Guidance — FastAPI (من محاضرات الطالب فقط)
  static final String chat = '$baseURl/chat';
  static final String quiz = '$baseURl/quiz';
  static final String quizSubmit = '$baseURl/quiz/submit';
  static final String guidanceImmediate = '$baseURl/guidance/immediate';
  static final String guidanceWeekly = '$baseURl/guidance/weekly';
}
