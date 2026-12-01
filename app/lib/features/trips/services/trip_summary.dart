import 'package:intl/intl.dart';

import '../../../domain/entities/card.dart';
import '../../../domain/entities/trip.dart';

/// Trip dates and route derived from its itinerary, falling back to the trip's own fields.
class TripSummary {
  final DateTime? startUtc;
  final DateTime? endUtc;
  final String? routeLabel;

  const TripSummary({this.startUtc, this.endUtc, this.routeLabel});

  /// "Sep 4 – Sep 9, 2026", "Sep 4, 2026", or null when no dates are known.
  String? get dateRangeLabel {
    final s = startUtc?.toLocal(), e = endUtc?.toLocal();
    if (s == null && e == null) return null;
    if (s == null || e == null) return DateFormat('MMM d, yyyy').format((s ?? e)!);
    final sameDay = s.year == e.year && s.month == e.month && s.day == e.day;
    if (sameDay) return DateFormat('MMM d, yyyy').format(s);
    final startFmt = s.year == e.year ? DateFormat('MMM d') : DateFormat('MMM d, yyyy');
    return '${startFmt.format(s)} – ${DateFormat('MMM d, yyyy').format(e)}';
  }

  /// "today", "in 12 days", "ongoing", "past", or null without dates.
  String? statusLabel(DateTime nowUtc) {
    final s = startUtc, e = endUtc ?? startUtc;
    if (s == null || e == null) return null;
    if (e.isBefore(nowUtc)) return 'past';
    if (!s.isAfter(nowUtc)) return 'ongoing';
    final local = s.toLocal(), today = nowUtc.toLocal();
    final days = DateTime(local.year, local.month, local.day)
        .difference(DateTime(today.year, today.month, today.day))
        .inDays;
    if (days <= 0) return 'today';
    return days == 1 ? 'tomorrow' : 'in $days days';
  }

  bool isPast(DateTime nowUtc) {
    final e = endUtc ?? startUtc;
    return e != null && e.isBefore(nowUtc);
  }
}

TripSummary summarizeTrip(Trip trip, List<TripCard> cards) {
  final starts = <DateTime>[];
  final ends = <DateTime>[];
  void add(List<DateTime> into, DateTime? t) {
    if (t != null) into.add(t.toUtc());
  }

  for (final c in cards) {
    if (c.isDeleted) continue;
    if (c is FlightCard) {
      add(starts, c.scheduledDeparture?.utcInstant);
      add(ends, c.scheduledArrival?.utcInstant ?? c.scheduledDeparture?.utcInstant);
    } else if (c is ParkingCard) {
      add(starts, c.entryTime?.utcInstant);
      add(ends, c.exitTime?.utcInstant);
    } else if (c is CarRentalCard) {
      add(starts, c.pickupTime?.utcInstant);
      add(ends, c.returnTime?.utcInstant);
    } else if (c is HotelCard) {
      add(starts, c.checkInTime?.utcInstant);
      add(ends, c.checkOutTime?.utcInstant);
    }
  }

  DateTime? minOf(List<DateTime> xs) => xs.isEmpty ? null : xs.reduce((a, b) => a.isBefore(b) ? a : b);
  DateTime? maxOf(List<DateTime> xs) => xs.isEmpty ? null : xs.reduce((a, b) => a.isAfter(b) ? a : b);

  final flights = cards
      .whereType<FlightCard>()
      .where((f) => !f.isDeleted && (f.departureAirport?.isNotEmpty ?? false) && (f.arrivalAirport?.isNotEmpty ?? false))
      .toList()
    ..sort((a, b) => (a.scheduledDeparture?.utcInstant ?? a.createdAt)
        .compareTo(b.scheduledDeparture?.utcInstant ?? b.createdAt));
  final outbound = flights.where((f) => f.direction == 'DEPARTURE').firstOrNull ?? flights.firstOrNull;
  final dest = trip.destination?.trim();

  return TripSummary(
    startUtc: minOf(starts) ?? trip.departureTime?.utcInstant.toUtc(),
    endUtc: maxOf(ends) ?? trip.arrivalTime?.utcInstant.toUtc(),
    routeLabel: outbound != null
        ? '${outbound.departureAirport!.toUpperCase()} → ${outbound.arrivalAirport!.toUpperCase()}'
        : (dest == null || dest.isEmpty ? null : dest),
  );
}
