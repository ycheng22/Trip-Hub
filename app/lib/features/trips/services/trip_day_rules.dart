import '../../../core/time/zoned_time.dart';
import '../../../domain/entities/card.dart';
import 'trip_zones.dart';

/// True when a return flight lands today (wall-clock date in the arrival airport's zone) —
/// the day the traveler needs to find their parked car.
bool isReturnDay(List<FlightCard> flights, TripZones zones, DateTime nowUtc) {
  for (final f in flights) {
    if (f.isDeleted || f.direction != 'RETURN') continue;
    final arrival = f.scheduledArrival;
    if (arrival == null) continue;
    final zone = zones.zoneForFlightTime(f, arrival: true);
    if (localDate(arrival.utcInstant, zone) == localDate(nowUtc, zone)) return true;
  }
  return false;
}
