import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _tzReady = false;

tz.Location _location(String ianaZone) {
  if (!_tzReady) {
    tzdata.initializeTimeZones();
    _tzReady = true;
  }
  try {
    return tz.getLocation(ianaZone);
  } catch (_) {
    return tz.UTC;
  }
}

final _localFormat = DateFormat('yyyy-MM-dd HH:mm');

/// Wall-clock text of [utc] in [ianaZone], e.g. "2026-11-25 17:35". Unknown zones fall back to UTC.
String formatLocalTime(DateTime utc, String ianaZone) {
  return _localFormat.format(tz.TZDateTime.from(utc, _location(ianaZone)));
}

final _hasOffset = RegExp(r'(Z|[+-]\d{2}:?\d{2})$', caseSensitive: false);
final _localPattern = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})[T ](\d{1,2}):(\d{2})(?::(\d{2}))?$');

/// Parses what the user typed. Text with a UTC offset ("...Z", "...-05:00") is an absolute instant;
/// anything else ("2026-11-25 17:35") is wall-clock time in [ianaZone]. Returns null if unparseable.
DateTime? parseLocalTime(String text, String ianaZone) {
  final t = text.trim();
  if (t.isEmpty) return null;
  if (_hasOffset.hasMatch(t)) return DateTime.tryParse(t.replaceFirst(' ', 'T'))?.toUtc();
  final m = _localPattern.firstMatch(t);
  if (m == null) return null;
  final parts = [for (var i = 1; i <= 5; i++) int.parse(m.group(i)!)];
  final seconds = int.tryParse(m.group(6) ?? '0') ?? 0;
  final (y, mo, d, h, mi) = (parts[0], parts[1], parts[2], parts[3], parts[4]);
  if (mo < 1 || mo > 12 || d < 1 || d > 31 || h > 23 || mi > 59) return null;
  return tz.TZDateTime(_location(ianaZone), y, mo, d, h, mi, seconds).toUtc();
}

/// "Sep 4, 5:43 PM EDT": [utc] shown in [ianaZone] with the zone abbreviation. Unknown zones fall back to UTC.
String formatZoned(DateTime utc, String ianaZone, {String pattern = 'MMM d, h:mm a'}) {
  final local = tz.TZDateTime.from(utc, _location(ianaZone));
  return '${DateFormat(pattern).format(local)} ${local.timeZoneName}';
}

/// The wall-clock calendar date of [utc] in [ianaZone], as `DateTime.utc(y, m, d)`.
DateTime localDate(DateTime utc, String ianaZone) {
  final local = tz.TZDateTime.from(utc, _location(ianaZone));
  return DateTime.utc(local.year, local.month, local.day);
}

String? _deviceZone;

/// The device's IANA time zone id (cached); 'UTC' if it cannot be read.
Future<String> deviceZoneId() async {
  if (_deviceZone != null) return _deviceZone!;
  try {
    _deviceZone = (await FlutterTimezone.getLocalTimezone()).identifier;
  } catch (_) {
    _deviceZone = 'UTC';
  }
  return _deviceZone!;
}

/// "EDT"/"EST"/"PST" for [ianaZone] at [at] (now by default).
String zoneAbbreviation(String ianaZone, [DateTime? at]) {
  final loc = _location(ianaZone);
  return tz.TZDateTime.from(at ?? DateTime.now().toUtc(), loc).timeZoneName;
}
