import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:app/core/time/time_triplet.dart';
import 'package:app/domain/entities/card.dart';
import 'package:app/features/trips/services/notification_calculator.dart';

void main() {
  setUpAll(() {
    tz.initializeTimeZones();
  });

  // Helper to create FlightCard
  FlightCard createFlightCard({
    required DateTime utcInstant,
    required String ianaTimeZone,
    bool confirmed = true,
    bool? hasCheckedBag,
  }) {
    final timeTriplet = TimeTriplet(
      utcInstant: utcInstant,
      ianaTimeZone: ianaTimeZone,
      rawLocalText: '',
      confirmedByUser: confirmed,
    );
    return FlightCard(
      id: 'f1',
      tripId: 't1',
      userId: 'u1',
      cardType: 'flight',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      schemaVersion: 1,
      isDeleted: false,
      scheduledDeparture: timeTriplet,
      scheduledArrival: timeTriplet,
      hasCheckedBag: hasCheckedBag,
    );
  }

  HotelCard createHotelCard({
    required DateTime utcInstant,
    required String ianaTimeZone,
    bool confirmed = true,
  }) {
    final timeTriplet = TimeTriplet(
      utcInstant: utcInstant,
      ianaTimeZone: ianaTimeZone,
      rawLocalText: '',
      confirmedByUser: confirmed,
    );
    return HotelCard(
      id: 'h1',
      tripId: 't1',
      userId: 'u1',
      cardType: 'hotel',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      schemaVersion: 1,
      isDeleted: false,
      checkOutTime: timeTriplet,
    );
  }

  ParkingCard createParkingCard({
    required DateTime utcInstant,
    required String ianaTimeZone,
    bool confirmed = true,
  }) {
    final timeTriplet = TimeTriplet(
      utcInstant: utcInstant,
      ianaTimeZone: ianaTimeZone,
      rawLocalText: '',
      confirmedByUser: confirmed,
    );
    return ParkingCard(
      id: 'p1',
      tripId: 't1',
      userId: 'u1',
      cardType: 'parking',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      schemaVersion: 1,
      isDeleted: false,
      exitTime: timeTriplet,
    );
  }

  group('NotificationCalculator', () {
    test('calculateFlightCheckIn triggers 24 hours before', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0); // 15:00 UTC
      final now = DateTime.utc(2026, 8, 19, 10, 0); // 10:00 UTC (before trigger)
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC');

      final trigger = NotificationCalculator.calculateFlightCheckIn(flight, now: now);
      expect(trigger, DateTime.utc(2026, 8, 19, 15, 0)); // 24 hours before
    });

    test('calculateFlightCheckIn returns null if unconfirmed', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0);
      final now = DateTime.utc(2026, 8, 19, 10, 0);
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC', confirmed: false);

      final trigger = NotificationCalculator.calculateFlightCheckIn(flight, now: now);
      expect(trigger, isNull);
    });

    test('calculateFlightCheckIn returns null if past', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0);
      final now = DateTime.utc(2026, 8, 19, 16, 0); // 16:00 UTC (after 24h trigger)
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC');

      final trigger = NotificationCalculator.calculateFlightCheckIn(flight, now: now);
      expect(trigger, isNull);
    });

    test('calculateBaggageDrop triggers 45m (domestic) or 60m (international)', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0); // 15:00 UTC
      final now = DateTime.utc(2026, 8, 20, 10, 0);
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC', hasCheckedBag: true);

      final domesticTrigger = NotificationCalculator.calculateBaggageDrop(flight, isDomestic: true, now: now);
      expect(domesticTrigger, DateTime.utc(2026, 8, 20, 14, 15)); // 45 min before

      final intlTrigger = NotificationCalculator.calculateBaggageDrop(flight, isDomestic: false, now: now);
      expect(intlTrigger, DateTime.utc(2026, 8, 20, 14, 0)); // 60 min before
    });

    test('calculateBaggageDrop returns null if no checked bags', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0);
      final now = DateTime.utc(2026, 8, 20, 10, 0);
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC', hasCheckedBag: false);

      final trigger = NotificationCalculator.calculateBaggageDrop(flight, now: now);
      expect(trigger, isNull);
    });

    test('calculateHotelCheckout triggers at 8:00 AM local time (New York DST)', () {
      // EDT is UTC-4
      // Checkout at 11:00 AM EDT (15:00 UTC) on August 20
      final checkoutTime = DateTime.utc(2026, 8, 20, 15, 0);
      final now = DateTime.utc(2026, 8, 19, 10, 0);
      final hotel = createHotelCard(utcInstant: checkoutTime, ianaTimeZone: 'America/New_York');

      final trigger = NotificationCalculator.calculateHotelCheckout(hotel, now: now);
      // Trigger should be 8:00 AM EDT -> 12:00 UTC
      expect(trigger, DateTime.utc(2026, 8, 20, 12, 0));
    });

    test('calculateHotelCheckout triggers at 8:00 AM local time (Tokyo)', () {
      // JST is UTC+9
      // Checkout at 10:00 AM JST (1:00 UTC) on August 20
      final checkoutTime = DateTime.utc(2026, 8, 20, 1, 0);
      final now = DateTime.utc(2026, 8, 19, 10, 0);
      final hotel = createHotelCard(utcInstant: checkoutTime, ianaTimeZone: 'Asia/Tokyo');

      final trigger = NotificationCalculator.calculateHotelCheckout(hotel, now: now);
      // Trigger should be 8:00 AM JST -> August 19, 23:00 UTC
      expect(trigger, DateTime.utc(2026, 8, 19, 23, 0));
    });

    test('calculateReturnParking triggers exactly at flight arrival', () {
      final flightTime = DateTime.utc(2026, 8, 20, 15, 0);
      final now = DateTime.utc(2026, 8, 20, 10, 0);
      final flight = createFlightCard(utcInstant: flightTime, ianaTimeZone: 'UTC');
      final parking = createParkingCard(utcInstant: DateTime.utc(2026, 8, 20, 16, 0), ianaTimeZone: 'UTC');

      final trigger = NotificationCalculator.calculateReturnParking(flight, parking, now: now);
      expect(trigger, DateTime.utc(2026, 8, 20, 15, 0));
    });
  });
}
