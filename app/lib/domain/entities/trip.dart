import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/time/time_triplet.dart';
import 'checklist_item.dart';

part 'trip.freezed.dart';

@freezed
abstract class Trip with _$Trip {
  const factory Trip({
    required String tripId,
    required String userId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,

    /// null = never customized (the UI shows defaultChecklist()); [] = intentionally empty.
    List<ChecklistItem>? checklist,
  }) = _Trip;
}
