import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../data/repositories/trip_repository_impl.dart';
import '../../../domain/entities/trip.dart';
import '../../auth/providers/auth_provider.dart';
import '../../demo/demo_provider.dart';
import '../../../core/time/time_triplet.dart';

part 'trip_provider.g.dart';

/// The user's trips from the local cache, refreshed from the server. With an empty cache it waits for the
/// server, so "no trips" is only shown when that is true.
@Riverpod(retry: noRetry)
Stream<List<Trip>> trips(Ref ref) async* {
  final auth = ref.watch(authStateProvider.future);
  final repo = ref.watch(tripRepositoryProvider);
  final seed = ref.watch(demoSeedProvider.future);
  seed.ignore();
  final user = await auth; // stays loading until sign-in is known
  if (user == null) {
    yield [];
    return;
  }

  // Demo visitors get their sample trip before the first fetch.
  final refresh = seed.then((_) => repo.fetchAndCacheTrips(user.uid));
  refresh.ignore(); // awaited below only when there is nothing to show yet
  final cached = await repo.watchTrips(user.uid).first;
  if (cached.isEmpty) await refresh;
  yield* repo.watchTrips(user.uid);
}

@riverpod
AsyncValue<Trip?> tripById(Ref ref, String tripId) {
  final trips = ref.watch(tripsProvider);
  return trips.whenData((list) => list.where((t) => t.tripId == tripId).firstOrNull);
}

@riverpod
class TripController extends _$TripController {
  @override
  FutureOr<void> build() {}

  Future<void> createTrip({
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  }) async {
    state = const AsyncValue.loading();
    try {
      final user = ref.read(authStateProvider).value;
      if (user == null) throw Exception('Not authenticated');

      await ref.read(tripRepositoryProvider).createTrip(
        user.uid,
        name: name,
        destination: destination,
        departureTime: departureTime,
        arrivalTime: arrivalTime,
      );
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> updateTrip(String tripId, {
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  }) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(tripRepositoryProvider).updateTrip(
        tripId,
        name: name,
        destination: destination,
        departureTime: departureTime,
        arrivalTime: arrivalTime,
      );
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> deleteTrip(String tripId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(tripRepositoryProvider).softDeleteTrip(tripId);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }
}
