import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'content.dart';
import 'pages.dart';

// داده‌های دریافتی از فایل content.json. اگر چیزی نباشد، مقدار داخل برنامه استفاده می‌شود.
final remote = ValueNotifier<Map<String, dynamic>>({});
const _cacheKey = 'remote_content';

Map<String, dynamic>? _parse(String text) {
  try {
    final data = jsonDecode(text);
    return data is Map<String, dynamic> ? data : null;
  } catch (_) {
    return null;
  }
}

// زمان آخرین دریافت موفق از اینترنت
final updatedAt = ValueNotifier<DateTime?>(null);
const _timeKey = 'remote_updated_at';

int _revision(Map<String, dynamic>? data) {
  final value = data?['revision'];
  return value is int ? value : 0;
}

Future<void> loadCache() async {
  Map<String, dynamic>? bundled, cached;
  try {
    bundled = _parse(await rootBundle.loadString('remote/content.json'));
  } catch (_) {}
  DateTime? time;
  try {
    final prefs = await SharedPreferences.getInstance();
    cached = _parse(prefs.getString(_cacheKey) ?? '');
    time = DateTime.tryParse(prefs.getString(_timeKey) ?? '');
  } catch (_) {}
  // نسخه تازه‌تر برنامه نباید پشت حافظه قدیمی پنهان بماند.
  final useCache = cached != null && _revision(cached) >= _revision(bundled);
  remote.value = (useCache ? cached : bundled) ?? {};
  updatedAt.value = useCache ? time : null;
}

Future<bool> refreshRemote() async {
  if (remoteContentUrl.isEmpty) return false;
  try {
    final response = await http.get(Uri.parse(remoteContentUrl)).timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) return false;
    final text = utf8.decode(response.bodyBytes);
    final data = _parse(text);
    if (data == null) return false;
    final prefs = await SharedPreferences.getInstance();
    // داده تکراری اعمال نمی‌شود تا اعلان‌ها بی‌دلیل پاک نشوند.
    if (text != prefs.getString(_cacheKey)) {
      remote.value = data;
      await prefs.setString(_cacheKey, text);
    }
    final now = DateTime.now();
    await prefs.setString(_timeKey, now.toIso8601String());
    updatedAt.value = now;
    return true;
  } catch (_) {
    return false;
  }
}

String setting(String key, String fallback) {
  final value = remote.value[key];
  return value is String && value.trim().isNotEmpty ? value.trim() : fallback;
}

List<Entry> remoteEntries(String key, IconData icon, List<Entry> fallback) {
  final list = remote.value[key];
  if (list is! List) return fallback;
  final result = <Entry>[
    for (final item in list)
      if (item is Map && item['title'] is String && item['text'] is String)
        (icon, item['title'] as String, item['text'] as String),
  ];
  // فهرست خالی عمدی پذیرفته می‌شود؛ فهرستی که همه موارد آن اشتباه است نه.
  return result.isEmpty && list.isNotEmpty ? fallback : result;
}
