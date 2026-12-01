import '../entities/card.dart';

abstract class CardRepository {
  Stream<List<TripCard>> watchTripCards(String tripId);
  Future<void> fetchAndCacheCards(String tripId);
  
  Future<String> saveFlight(String tripId, FlightCard card);
  Future<String> saveParking(String tripId, ParkingCard card);
  Future<void> saveCarRental(String tripId, CarRentalCard card);
  Future<void> saveHotel(String tripId, HotelCard card);
  Future<void> saveSpot(String tripId, SpotCard card);
  Future<void> deleteCard(String tripId, TripCard card);
}
