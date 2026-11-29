const _weekdayLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
const _weekdayAbbr = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
const _weekdayFull = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];
const _monthFull = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];
const _monthAbbr = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// حرف اليوم (M T W...) — DateTime.weekday: 1=Mon .. 7=Sun
String weekdayLetter(DateTime d) => _weekdayLetters[d.weekday - 1];
String weekdayAbbr(DateTime d) => _weekdayAbbr[d.weekday - 1];
String weekdayFull(DateTime d) => _weekdayFull[d.weekday - 1];

/// Thursday, November 26
String fullDate(DateTime d) => '${weekdayFull(d)}, ${_monthFull[d.month - 1]} ${d.day}';

/// Nov 26
String shortDate(DateTime d) => '${_monthAbbr[d.month - 1]} ${d.day}';

int _h12(int hour24) => hour24 % 12 == 0 ? 12 : hour24 % 12;
String _period(int minutes) => ((minutes ~/ 60) % 24) >= 12 ? 'PM' : 'AM';
String _mm(int minutes) => (minutes % 60).toString().padLeft(2, '0');

/// 840 → "2:00 PM"
String formatTime(int minutes) {
  final m = minutes % (24 * 60);
  return '${_h12(m ~/ 60)}:${_mm(m)} ${_period(m)}';
}

String _padded(int minutes) {
  final m = minutes % (24 * 60);
  return '${_h12(m ~/ 60).toString().padLeft(2, '0')}:${_mm(m)}';
}

/// "05:00 - 06:15 PM" — أو "11:30 AM - 12:15 PM" لو الفترتين مختلفتين.
String formatRange(int start, int end) {
  final s = start % (24 * 60);
  final e = end % (24 * 60);
  if (_period(s) == _period(e)) return '${_padded(s)} - ${_padded(e)} ${_period(e)}';
  return '${_padded(s)} ${_period(s)} - ${_padded(e)} ${_period(e)}';
}

/// 45 → "45 min" · 75 → "1h 15m" · 120 → "2h"
String formatDuration(int minutes) {
  if (minutes < 60) return '$minutes min';
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0 ? '${h}h' : '${h}h ${m}m';
}

/// 210 → "3.5"
String formatHours(int minutes) => (minutes / 60).toStringAsFixed(1);

/// 1490 → "24:50"
String formatClockSeconds(int seconds) {
  final s = seconds < 0 ? 0 : seconds;
  return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}
