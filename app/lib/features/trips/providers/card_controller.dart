import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/entities/card.dart';
import '../../../data/repositories/card_repository_impl.dart';

part 'card_controller.g.dart';

@Riverpod(keepAlive: true)
class CardController extends _$CardController {
  @override
  FutureOr<void> build() {}

  // Since we don't have separate create/update domain repository methods yet,
  // we'll use the API directly for this basic implementation.
  // In a robust architecture, these would be in the CardRepository interface.
  
  Future<String> saveFlight(String tripId, FlightCard card) async {
    state = const AsyncValue.loading();
    try {
      final id = await ref.read(cardRepositoryProvider).saveFlight(tripId, card);
      state = const AsyncValue.data(null);
      return id;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<String> saveParking(String tripId, ParkingCard card) async {
    state = const AsyncValue.loading();
    try {
      final id = await ref.read(cardRepositoryProvider).saveParking(tripId, card);
      state = const AsyncValue.data(null);
      return id;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> saveCarRental(String tripId, CarRentalCard card) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(cardRepositoryProvider).saveCarRental(tripId, card);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> saveHotel(String tripId, HotelCard card) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(cardRepositoryProvider).saveHotel(tripId, card);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> saveSpot(String tripId, SpotCard card) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(cardRepositoryProvider).saveSpot(tripId, card);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> deleteCard(String tripId, TripCard card) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(cardRepositoryProvider).deleteCard(tripId, card);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }
}
