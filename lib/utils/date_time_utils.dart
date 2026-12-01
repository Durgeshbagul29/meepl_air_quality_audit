import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeUtils {
  DateTimeUtils._();

  static final DateFormat _date = DateFormat('dd MMM yyyy');
  static final DateFormat _dateTime = DateFormat('dd MMM yyyy, hh:mm a');

  static String formatDate(DateTime? d) => d == null ? '—' : _date.format(d);
  static String formatDateTime(DateTime? d) => d == null ? '—' : _dateTime.format(d);

  /// Times are stored as 'HH:mm' strings.
  static String formatTimeOfDay(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static TimeOfDay? parseTime(String? s) {
    if (s == null || s.isEmpty) return null;
    final p = s.split(':');
    if (p.length != 2) return null;
    final h = int.tryParse(p[0]);
    final m = int.tryParse(p[1]);
    if (h == null || m == null) return null;
    return TimeOfDay(hour: h, minute: m);
  }

  static String displayTime(String? s) {
    final t = parseTime(s);
    if (t == null) return '—';
    final dt = DateTime(2000, 1, 1, t.hour, t.minute);
    return DateFormat('hh:mm a').format(dt);
  }

  /// Hour slot label like '09:00–10:00' for the [index]th hour after [from].
  static String slot(String? from, int index) {
    final t = parseTime(from);
    if (t == null) return '';
    final start = (t.hour + index) % 24;
    final end = (start + 1) % 24;
    String f(int h) => '${h.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    return '${f(start)}–${f(end)}';
  }
}
