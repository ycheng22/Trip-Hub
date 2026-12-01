import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/time/time_triplet.dart';
import '../../../core/time/zoned_time.dart';
import '../../../domain/entities/card.dart';
import '../providers/card_provider.dart';
import '../providers/external_data_provider.dart';

part 'trip_zones.g.dart';

/// Which IANA zone applies to each card's times in one trip.
///
/// Flights use their airport's zone; parking uses the outbound flight's departure airport,
/// rental and hotel use the outbound flight's arrival airport; anything else uses the device zone.
class TripZones {
  const TripZones({required this.airportZones, required this.flights, required this.deviceZone});

  final Map<String, String> airportZones; // IATA -> IANA
  final List<FlightCard> flights; // non-deleted, ordered by scheduledDeparture
  final String deviceZone;

  static String _code(String? iata) => (iata ?? '').trim().toUpperCase();

  String zoneForFlightTime(FlightCard f, {required bool arrival}) {
    final byAirport = airportZones[_code(arrival ? f.arrivalAirport : f.departureAirport)];
    if (byAirport != null) return byAirport;
    final TimeTriplet? t = arrival ? f.scheduledArrival : f.scheduledDeparture;
    if (t != null && t.ianaTimeZone != 'UTC') return t.ianaTimeZone;
    return deviceZone;
  }

  FlightCard? get _outbound =>
      flights.where((f) => f.direction == 'DEPARTURE').firstOrNull ?? flights.firstOrNull;

  /// Zone of the home airport where the car is parked (outbound departure).
  String get parkingZone {
    final out = _outbound;
    return out == null ? deviceZone : zoneForFlightTime(out, arrival: false);
  }

  /// Zone of the destination (outbound arrival): rental car and hotel.
  String get destinationZone {
    final out = _outbound;
    return out == null ? deviceZone : zoneForFlightTime(out, arrival: true);
  }

  String zoneForCard(TripCard card, {bool isEnd = false}) {
    if (card is FlightCard) return zoneForFlightTime(card, arrival: isEnd);
    if (card is ParkingCard) return parkingZone;
    if (card is CarRentalCard || card is HotelCard) return destinationZone;
    return deviceZone;
  }
}

@riverpod
Future<TripZones> tripZones(Ref ref, String tripId) async {
  final cards = await ref.watch(tripCardsProvider(tripId).future);
  final flights = cards.whereType<FlightCard>().where((f) => !f.isDeleted).toList()
    ..sort((a, b) => (a.scheduledDeparture?.utcInstant ?? a.createdAt)
        .compareTo(b.scheduledDeparture?.utcInstant ?? b.createdAt));

  final codes = <String>{
    for (final f in flights) ...[TripZones._code(f.departureAirport), TripZones._code(f.arrivalAirport)],
  }..remove('');

  var airportZones = <String, String>{};
  if (codes.isNotEmpty) {
    try {
      final airports = await ref.watch(airportsProvider((codes.toList()..sort()).take(10).join(',')).future);
      airportZones = {for (final a in airports) a.iata: a.ianaTimeZone};
    } catch (_) {
      // Zones fall back to the triplet zone or the device zone.
    }
  }
  return TripZones(airportZones: airportZones, flights: flights, deviceZone: await deviceZoneId());
}
