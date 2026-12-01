import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/time/time_triplet.dart';

part 'card.freezed.dart';

abstract class TripCard {
  String get id;
  String get tripId;
  String get cardType;
  DateTime get createdAt;
  DateTime get updatedAt;
  bool get isDeleted;
}

extension TripCardX on TripCard {
  bool get isPast {
    final now = DateTime.now().toUtc();
    if (this is FlightCard) {
      final f = this as FlightCard;
      final time = f.scheduledArrival ?? f.scheduledDeparture;
      if (time != null) {
        return time.utcInstant.isBefore(now);
      }
    } else if (this is ParkingCard) {
      final p = this as ParkingCard;
      final time = p.exitTime ?? p.entryTime;
      if (time != null) {
        return time.utcInstant.isBefore(now);
      }
    } else if (this is CarRentalCard) {
      final r = this as CarRentalCard;
      final time = r.returnTime ?? r.pickupTime;
      if (time != null) {
        return time.utcInstant.isBefore(now);
      }
    } else if (this is HotelCard) {
      final h = this as HotelCard;
      final time = h.checkOutTime ?? h.checkInTime;
      if (time != null) {
        return time.utcInstant.isBefore(now);
      }
    } else if (this is SpotCard) {
      final s = this as SpotCard;
      return s.hasVisited == true;
    }
    return false;
  }
}

@freezed
abstract class FlightCard with _$FlightCard implements TripCard {
  const factory FlightCard({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? direction,
    String? airline,
    String? flightNumber,
    String? confirmationCode,
    String? departureAirport,
    String? terminal,
    String? gate,
    TimeTriplet? scheduledDeparture,
    String? arrivalAirport,
    TimeTriplet? scheduledArrival,
    String? seat,
    String? boardingGroup,
    bool? hasCheckedBag,
    List<String>? passengerNames,
  }) = _FlightCard;
}

@freezed
abstract class ParkingCard with _$ParkingCard implements TripCard {
  const factory ParkingCard({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? lotName,
    String? address,
    String? spotNumber,
    String? landmark,
    TimeTriplet? entryTime,
    TimeTriplet? exitTime,
    double? dailyRate,
    bool? hasShuttle,
    String? shuttleFrequency,
    bool? needsPhoneReservation,
    String? shuttlePhone,
  }) = _ParkingCard;
}

@freezed
abstract class CarRentalCard with _$CarRentalCard implements TripCard {
  const factory CarRentalCard({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? company,
    String? confirmationCode,
    TimeTriplet? pickupTime,
    String? pickupAddress,
    TimeTriplet? returnTime,
    String? returnAddress,
    String? carType,
    bool? isAirportLocation,
    String? phone,
  }) = _CarRentalCard;
}

@freezed
abstract class HotelCard with _$HotelCard implements TripCard {
  const factory HotelCard({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? hotelName,
    String? address,
    TimeTriplet? checkInTime,
    TimeTriplet? checkOutTime,
    String? phone,
    String? confirmationCode,
    bool? includesBreakfast,
    bool? includesParking,
  }) = _HotelCard;
}

@freezed
abstract class SpotCard with _$SpotCard implements TripCard {
  const factory SpotCard({
    required String id,
    required String tripId,
    required String userId,
    required String cardType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int schemaVersion,
    required bool isDeleted,
    
    String? spotName,
    String? address,
    String? category,
    String? notes,
    bool? hasVisited,
  }) = _SpotCard;
}
