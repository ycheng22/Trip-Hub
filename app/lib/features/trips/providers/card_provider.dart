import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/entities/card.dart';
import '../../../data/repositories/card_repository_impl.dart';

part 'card_provider.g.dart';

@riverpod
Stream<List<TripCard>> tripCards(Ref ref, String tripId) {
  final repository = ref.watch(cardRepositoryProvider);
  
  // Asynchronously fetch from remote to update local cache
  Future.microtask(() => repository.fetchAndCacheCards(tripId));
  
  return repository.watchTripCards(tripId);
}
