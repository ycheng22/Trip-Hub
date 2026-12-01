import '../../../domain/entities/card.dart';
import 'trip_zones.dart';

enum NextUpKind { checkIn, bagDrop, departure, carPickup, carReturn, hotelCheckIn, hotelCheckOut }

/// The single most relevant upcoming moment of a trip.
class NextUp {
  const NextUp({
    required this.kind,
    required this.title,
    required this.atUtc,
    required this.zone,
    required this.isDeadline,
    required this.confirmed,
    required this.cardId,
  });

  final NextUpKind kind;
  final String title;
  final DateTime atUtc;
  final String zone; // IANA zone to show [atUtc] in
  final bool isDeadline; // e.g. bag drop closes
  final bool confirmed; // the underlying time was confirmed by the user
  final String cardId;
}

/// "in 52 min", "in 3h 10m", "in 2 days".
String formatCountdown(Duration d) {
  if (d.inMinutes < 1) return 'in <1 min';
  if (d.inMinutes < 60) return 'in ${d.inMinutes} min';
  if (d.inHours < 24) {
    final m = d.inMinutes % 60;
    return m == 0 ? 'in ${d.inHours}h' : 'in ${d.inHours}h ${m}m';
  }
  return d.inDays == 1 ? 'in 1 day' : 'in ${d.inDays} days';
}

class NextUpCalculator {
  static const _checkInLead = Duration(hours: 24);
  static const _bagDropLead = Duration(minutes: 45); // domestic default, as in NotificationCalculator

  /// Earliest candidate that has not passed yet; works whether or not times are confirmed.
  static NextUp? pick(List<TripCard> cards, DateTime nowUtc, TripZones zones) {
    final candidates = <NextUp>[];

    for (final card in cards) {
      if (card.isDeleted) continue;

      void add(NextUpKind kind, String title, DateTime at, String zone, bool confirmed, {bool deadline = false}) {
        if (at.isBefore(nowUtc)) return;
        candidates.add(NextUp(
          kind: kind,
          title: title,
          atUtc: at,
          zone: zone,
          isDeadline: deadline,
          confirmed: confirmed,
          cardId: card.id,
        ));
      }

      if (card is FlightCard) {
        final dep = card.scheduledDeparture;
        if (dep == null) continue;
        final zone = zones.zoneForFlightTime(card, arrival: false);
        final number = card.flightNumber?.trim() ?? '';
        final from = card.departureAirport?.trim() ?? '';
        final departs = [
          'Flight',
          if (number.isNotEmpty) number,
          'departs',
          if (from.isNotEmpty) from,
        ].join(' ');
        add(NextUpKind.checkIn, 'Check-in opens', dep.utcInstant.subtract(_checkInLead), zone, dep.confirmedByUser);
        if (card.hasCheckedBag == true) {
          add(NextUpKind.bagDrop, 'Bag drop closes', dep.utcInstant.subtract(_bagDropLead), zone, dep.confirmedByUser,
              deadline: true);
        }
        add(NextUpKind.departure, departs, dep.utcInstant, zone, dep.confirmedByUser);
      } else if (card is CarRentalCard) {
        final zone = zones.zoneForCard(card);
        final company = card.company?.trim() ?? '';
        if (card.pickupTime != null) {
          add(NextUpKind.carPickup, company.isEmpty ? 'Pick up rental car' : 'Pick up $company car',
              card.pickupTime!.utcInstant, zone, card.pickupTime!.confirmedByUser);
        }
        if (card.returnTime != null) {
          add(NextUpKind.carReturn, company.isEmpty ? 'Return rental car' : 'Return $company car',
              card.returnTime!.utcInstant, zone, card.returnTime!.confirmedByUser,
              deadline: true);
        }
      } else if (card is HotelCard) {
        final zone = zones.zoneForCard(card);
        if (card.checkInTime != null) {
          add(NextUpKind.hotelCheckIn, 'Hotel check-in', card.checkInTime!.utcInstant, zone,
              card.checkInTime!.confirmedByUser);
        }
        if (card.checkOutTime != null) {
          add(NextUpKind.hotelCheckOut, 'Hotel check-out', card.checkOutTime!.utcInstant, zone,
              card.checkOutTime!.confirmedByUser);
        }
      }
    }

    if (candidates.isEmpty) return null;
    candidates.sort((a, b) => a.atUtc.compareTo(b.atUtc));
    return candidates.first;
  }
}
