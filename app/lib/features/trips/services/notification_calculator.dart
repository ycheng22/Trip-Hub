import 'package:timezone/timezone.dart' as tz;
import '../../../core/time/time_triplet.dart';
import '../../../domain/entities/card.dart';

/// One reminder a card would produce, before any confirmation or past-time filtering.
class ReminderSpec {
  const ReminderSpec({
    required this.kind,
    required this.title,
    required this.triggerUtc,
    required this.confirmed,
    required this.isDeadline,
  });

  final String kind; // checkIn, bagDrop, carPickup, carReturn, hotelCheckout
  final String title;
  final DateTime triggerUtc;
  final bool confirmed;
  final bool isDeadline;
}

class NotificationCalculator {
  static const _checkInLead = Duration(hours: 24);
  static const _carPickupLead = Duration(hours: 2);
  static const _carReturnLead = Duration(hours: 3);

  /// Every reminder [card] would get, unfiltered (the UI classifies them). Same offsets as the
  /// calculate* methods below.
  static List<ReminderSpec> specsFor(TripCard card, {bool isDomestic = true}) {
    final specs = <ReminderSpec>[];
    if (card is FlightCard) {
      final dep = card.scheduledDeparture;
      if (dep != null) {
        specs.add(ReminderSpec(
            kind: 'checkIn',
            title: 'Check-in opens',
            triggerUtc: dep.utcInstant.subtract(_checkInLead),
            confirmed: dep.confirmedByUser,
            isDeadline: false));
        if (card.hasCheckedBag == true) {
          specs.add(ReminderSpec(
              kind: 'bagDrop',
              title: 'Bag drop closes',
              triggerUtc: dep.utcInstant.subtract(Duration(minutes: isDomestic ? 45 : 60)),
              confirmed: dep.confirmedByUser,
              isDeadline: true));
        }
      }
    } else if (card is CarRentalCard) {
      final pickup = card.pickupTime;
      if (pickup != null) {
        specs.add(ReminderSpec(
            kind: 'carPickup',
            title: 'Pick up car',
            triggerUtc: pickup.utcInstant.subtract(_carPickupLead),
            confirmed: pickup.confirmedByUser,
            isDeadline: false));
      }
      final ret = card.returnTime;
      if (ret != null) {
        specs.add(ReminderSpec(
            kind: 'carReturn',
            title: 'Return car',
            triggerUtc: ret.utcInstant.subtract(_carReturnLead),
            confirmed: ret.confirmedByUser,
            isDeadline: true));
      }
    } else if (card is HotelCard) {
      final out = card.checkOutTime;
      final trigger = out == null ? null : _hotelCheckoutUtc(out);
      if (out != null && trigger != null) {
        specs.add(ReminderSpec(
            kind: 'hotelCheckout',
            title: 'Hotel check-out (8:00 AM)',
            triggerUtc: trigger,
            confirmed: out.confirmedByUser,
            isDeadline: false));
      }
    }
    return specs;
  }

  /// 8:00 AM wall-clock time on the checkout date, in the checkout time's own zone.
  static DateTime? _hotelCheckoutUtc(TimeTriplet checkOut) {
    if (checkOut.ianaTimeZone.isEmpty) return null;
    tz.Location location;
    try {
      location = tz.getLocation(checkOut.ianaTimeZone);
    } catch (e) {
      return null; // Invalid timezone
    }
    final local = tz.TZDateTime.from(checkOut.utcInstant, location);
    return tz.TZDateTime(location, local.year, local.month, local.day, 8, 0, 0).toUtc();
  }

  /// 1. Check-in reminder (24 hours before flight departure)
  static DateTime? calculateFlightCheckIn(FlightCard flight, {DateTime? now}) {
    if (flight.scheduledDeparture == null || !flight.scheduledDeparture!.confirmedByUser) {
      return null;
    }
    final trigger = flight.scheduledDeparture!.utcInstant.subtract(const Duration(hours: 24));
    return _filterPast(trigger, now: now);
  }

  /// 2. Baggage drop / Latest arrival at airport
  /// Domestic: 45 min before departure
  /// International: 60 min before departure
  static DateTime? calculateBaggageDrop(FlightCard flight, {bool isDomestic = true, DateTime? now}) {
    if (flight.hasCheckedBag != true) return null;
    if (flight.scheduledDeparture == null || !flight.scheduledDeparture!.confirmedByUser) {
      return null;
    }
    final minBefore = isDomestic ? 45 : 60;
    final trigger = flight.scheduledDeparture!.utcInstant.subtract(Duration(minutes: minBefore));
    return _filterPast(trigger, now: now);
  }

  /// 3. Car pickup (2 hours before pickup)
  static DateTime? calculateCarPickup(CarRentalCard car, {DateTime? now}) {
    if (car.pickupTime == null || !car.pickupTime!.confirmedByUser) return null;
    final trigger = car.pickupTime!.utcInstant.subtract(const Duration(hours: 2));
    return _filterPast(trigger, now: now);
  }

  /// 4. Car dropoff (3 hours before return)
  static DateTime? calculateCarDropoff(CarRentalCard car, {DateTime? now}) {
    if (car.returnTime == null || !car.returnTime!.confirmedByUser) return null;
    final trigger = car.returnTime!.utcInstant.subtract(const Duration(hours: 3));
    return _filterPast(trigger, now: now);
  }

  /// 5. Hotel checkout (8:00 AM local time on checkout date, according to hotel's timezone)
  static DateTime? calculateHotelCheckout(HotelCard hotel, {DateTime? now}) {
    if (hotel.checkOutTime == null || !hotel.checkOutTime!.confirmedByUser) return null;
    
    final trigger = _hotelCheckoutUtc(hotel.checkOutTime!);
    if (trigger == null) return null;
    return _filterPast(trigger, now: now);
  }

  /// 6. Return parking (Parking card expanded and pinned when return flight lands on that day)
  /// Triggers exactly at the return flight's scheduledArrival time
  static DateTime? calculateReturnParking(FlightCard returnFlight, ParkingCard parking, {DateTime? now}) {
    if (returnFlight.scheduledArrival == null || !returnFlight.scheduledArrival!.confirmedByUser) return null;
    if (parking.exitTime == null || !parking.exitTime!.confirmedByUser) return null; // We need exitTime to exist
    
    // Check if flight arrival and parking exit happen on the same local calendar day?
    // The requirement says "返程落地当天", so triggering at scheduledArrival is the goal.
    final trigger = returnFlight.scheduledArrival!.utcInstant;
    return _filterPast(trigger, now: now);
  }

  static DateTime? _filterPast(DateTime triggerTime, {DateTime? now}) {
    final currentTime = now ?? DateTime.now().toUtc();
    // Return null if triggerTime is already in the past
    if (triggerTime.isBefore(currentTime)) {
      return null;
    }
    return triggerTime;
  }
}
