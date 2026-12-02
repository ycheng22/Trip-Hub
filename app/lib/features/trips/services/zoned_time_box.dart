import 'package:flutter/material.dart';

import '../../../core/time/time_triplet.dart';
import '../../../core/time/zoned_time.dart';

/// One time input of a card form: shows/edits wall-clock time in the card's zone.
///
/// A saved triplet keeps its own zone unless it is the legacy 'UTC' placeholder, in which case the
/// zone derived from the trip's airports (see TripZones) is used.
class ZonedTimeBox {
  ZonedTimeBox(this.existing)
      : ctrl = TextEditingController(
          text: existing == null ? '' : formatLocalTime(existing.utcInstant, existing.ianaTimeZone),
        );

  final TimeTriplet? existing;
  final TextEditingController ctrl;
  String? _derivedZone;

  bool get _usesDerived => existing == null || existing!.ianaTimeZone == 'UTC';

  String get zone => _usesDerived ? (_derivedZone ?? 'UTC') : existing!.ianaTimeZone;

  /// Call once the trip's zones are known; re-renders legacy 'UTC' times in the derived zone.
  void applyDerived(String derivedZone) {
    _derivedZone = derivedZone;
    final e = existing;
    if (e != null && e.ianaTimeZone == 'UTC') ctrl.text = formatLocalTime(e.utcInstant, derivedZone);
  }

  static const hint = 'e.g. 2026-09-04 15:00';

  /// "Check-in, EST local time" — shows just "local time" until the zone is known.
  String label(String base) {
    final abbr = _derivedZone == null && _usesDerived ? 'local' : '${zoneAbbreviation(zone)} local';
    return '$base, $abbr time';
  }

  TimeTriplet? toTriplet({required bool confirmed}) {
    final text = ctrl.text.trim();
    if (text.isEmpty) return null;
    final utc = parseLocalTime(text, zone);
    if (utc == null) return null;
    return TimeTriplet(utcInstant: utc, ianaTimeZone: zone, rawLocalText: text, confirmedByUser: confirmed);
  }

  static String? validate(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return parseLocalTime(v, 'UTC') == null ? 'Use YYYY-MM-DD HH:MM (local time)' : null;
  }

  void dispose() => ctrl.dispose();
}
