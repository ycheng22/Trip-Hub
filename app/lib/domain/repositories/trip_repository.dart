import '../entities/trip.dart';
import '../../core/time/time_triplet.dart';
import '../entities/checklist_item.dart';

abstract class TripRepository {
  Stream<List<Trip>> watchTrips(String userId);
  Future<void> fetchAndCacheTrips(String userId);
  Future<void> createTrip(String userId, {
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  });
  Future<void> updateTrip(String tripId, {
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  });
  /// Replaces the whole checklist ([] is a valid, persisted value).
  Future<void> updateChecklist(String tripId, List<ChecklistItem> items);
  Future<void> softDeleteTrip(String tripId);
}
