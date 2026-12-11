/// Dio غالباً برجع `Map<dynamic, dynamic>` — التحويل الآمن لـ `Map<String, dynamic>`.
Map<String, dynamic>? asJsonMap(dynamic value) {
  if (value == null) return null;
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, v) => MapEntry(key.toString(), v));
  }
  return null;
}

int? asJsonInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

double? asJsonDouble(dynamic value) {
  if (value == null) return null;
  if (value is double) return value;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

String? asJsonString(dynamic value) {
  if (value == null) return null;
  if (value is String) return value;
  return value.toString();
}
