import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/repositories/trip_repository_impl.dart';
import '../../../domain/entities/checklist_item.dart';

part 'checklist_controller.g.dart';

/// Saves a trip's whole checklist through the API and refreshes the local cache.
@Riverpod(keepAlive: true)
class ChecklistController extends _$ChecklistController {
  @override
  FutureOr<void> build() {}

  Future<void> save(String tripId, List<ChecklistItem> items) {
    return ref.read(tripRepositoryProvider).updateChecklist(tripId, items);
  }
}
