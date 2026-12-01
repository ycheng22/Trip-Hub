import '../../../core/time/zoned_time.dart';
import '../../../domain/entities/card.dart';
import 'trip_zones.dart';

class TimelineEntry {
  const TimelineEntry({required this.card, required this.sortUtc, required this.zone});

  final TripCard card;
  final DateTime sortUtc;
  final String zone; // IANA zone the card's time is shown in
}

/// All entries that fall on one wall-clock calendar day in their own zone.
class TimelineDay {
  const TimelineDay({required this.date, required this.zone, required this.entries, required this.isPast});

  final DateTime date; // wall-clock date as DateTime.utc(y, m, d)
  final String zone; // zone of the first entry (used for Today/Tomorrow)
  final List<TimelineEntry> entries;
  final bool isPast;
}

class TimelineModel {
  const TimelineModel({required this.days, required this.unscheduled, required this.ideas});

  final List<TimelineDay> days; // ascending
  final List<TripCard> unscheduled; // timed card types without their start time
  final List<SpotCard> ideas; // spots have no date

  bool get isEmpty => days.isEmpty && unscheduled.isEmpty && ideas.isEmpty;
}

DateTime? _startOf(TripCard c) {
  if (c is FlightCard) return c.scheduledDeparture?.utcInstant;
  if (c is ParkingCard) return c.entryTime?.utcInstant;
  if (c is CarRentalCard) return c.pickupTime?.utcInstant;
  if (c is HotelCard) return c.checkInTime?.utcInstant;
  return null;
}

/// Groups a trip's cards by local day. Flights sort by departure, parking by entry, rentals by
/// pickup, hotels by check-in. Spots always go to `ideas`.
TimelineModel buildTimeline(List<TripCard> cards, TripZones zones, DateTime nowUtc) {
  final entries = <TimelineEntry>[];
  final unscheduled = <TripCard>[];
  final ideas = <SpotCard>[];

  for (final card in cards) {
    if (card.isDeleted) continue;
    if (card is SpotCard) {
      ideas.add(card);
      continue;
    }
    final start = _startOf(card);
    if (start == null) {
      unscheduled.add(card);
    } else {
      entries.add(TimelineEntry(card: card, sortUtc: start.toUtc(), zone: zones.zoneForCard(card)));
    }
  }

  entries.sort((a, b) => a.sortUtc.compareTo(b.sortUtc));
  final byDay = <DateTime, List<TimelineEntry>>{};
  for (final e in entries) {
    byDay.putIfAbsent(localDate(e.sortUtc, e.zone), () => []).add(e);
  }
  final days = [
    for (final d in (byDay.keys.toList()..sort()))
      TimelineDay(
        date: d,
        zone: byDay[d]!.first.zone,
        entries: byDay[d]!,
        isPast: byDay[d]!.every((e) => e.card.isPast),
      ),
  ];

  return TimelineModel(days: days, unscheduled: unscheduled, ideas: ideas);
}
