import 'package:drift/drift.dart';
import '../database.dart';
import '../tables.dart';

part 'trip_dao.g.dart';

@DriftAccessor(tables: [TripsTable])
class TripDao extends DatabaseAccessor<AppDatabase> with _$TripDaoMixin {
  TripDao(AppDatabase db) : super(db);

  Stream<List<TripEntity>> watchUserTrips(String userId) {
    return (select(tripsTable)
          ..where((t) => t.userId.equals(userId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(TripEntity trip) {
    return into(tripsTable).insertOnConflictUpdate(trip);
  }
  
  Future<void> insertOrUpdateMany(List<TripEntity> newTrips) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(tripsTable, newTrips);
    });
  }

  Future<void> softDelete(String tripId) {
    return (update(tripsTable)..where((t) => t.tripId.equals(tripId)))
        .write(const TripsTableCompanion(isDeleted: Value(true)));
  }
}
