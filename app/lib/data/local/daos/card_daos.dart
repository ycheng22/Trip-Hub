import 'package:drift/drift.dart';
import '../database.dart';
import '../tables.dart';

part 'card_daos.g.dart';

@DriftAccessor(tables: [FlightsTable])
class FlightDao extends DatabaseAccessor<AppDatabase> with _$FlightDaoMixin {
  FlightDao(super.db);

  Stream<List<FlightEntity>> watchTripFlights(String tripId) {
    return (select(flightsTable)
          ..where((t) => t.tripId.equals(tripId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(FlightEntity card) {
    return into(flightsTable).insertOnConflictUpdate(card);
  }

  Future<void> insertOrUpdateMany(List<FlightEntity> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(flightsTable, cards);
    });
  }

  Future<void> softDelete(String id) {
    return (update(flightsTable)..where((t) => t.id.equals(id)))
        .write(const FlightsTableCompanion(isDeleted: Value(true)));
  }
}

@DriftAccessor(tables: [ParkingTable])
class ParkingDao extends DatabaseAccessor<AppDatabase> with _$ParkingDaoMixin {
  ParkingDao(super.db);

  Stream<List<ParkingEntity>> watchTripParking(String tripId) {
    return (select(parkingTable)
          ..where((t) => t.tripId.equals(tripId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(ParkingEntity card) {
    return into(parkingTable).insertOnConflictUpdate(card);
  }

  Future<void> insertOrUpdateMany(List<ParkingEntity> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(parkingTable, cards);
    });
  }

  Future<void> softDelete(String id) {
    return (update(parkingTable)..where((t) => t.id.equals(id)))
        .write(const ParkingTableCompanion(isDeleted: Value(true)));
  }
}

@DriftAccessor(tables: [CarRentalsTable])
class CarRentalDao extends DatabaseAccessor<AppDatabase> with _$CarRentalDaoMixin {
  CarRentalDao(super.db);

  Stream<List<CarRentalEntity>> watchTripRentals(String tripId) {
    return (select(carRentalsTable)
          ..where((t) => t.tripId.equals(tripId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(CarRentalEntity card) {
    return into(carRentalsTable).insertOnConflictUpdate(card);
  }

  Future<void> insertOrUpdateMany(List<CarRentalEntity> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(carRentalsTable, cards);
    });
  }

  Future<void> softDelete(String id) {
    return (update(carRentalsTable)..where((t) => t.id.equals(id)))
        .write(const CarRentalsTableCompanion(isDeleted: Value(true)));
  }
}

@DriftAccessor(tables: [HotelsTable])
class HotelDao extends DatabaseAccessor<AppDatabase> with _$HotelDaoMixin {
  HotelDao(super.db);

  Stream<List<HotelEntity>> watchTripHotels(String tripId) {
    return (select(hotelsTable)
          ..where((t) => t.tripId.equals(tripId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(HotelEntity card) {
    return into(hotelsTable).insertOnConflictUpdate(card);
  }

  Future<void> insertOrUpdateMany(List<HotelEntity> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(hotelsTable, cards);
    });
  }

  Future<void> softDelete(String id) {
    return (update(hotelsTable)..where((t) => t.id.equals(id)))
        .write(const HotelsTableCompanion(isDeleted: Value(true)));
  }
}

@DriftAccessor(tables: [SpotsTable])
class SpotDao extends DatabaseAccessor<AppDatabase> with _$SpotDaoMixin {
  SpotDao(super.db);

  Stream<List<SpotEntity>> watchTripSpots(String tripId) {
    return (select(spotsTable)
          ..where((t) => t.tripId.equals(tripId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }

  Future<void> insertOrUpdate(SpotEntity card) {
    return into(spotsTable).insertOnConflictUpdate(card);
  }

  Future<void> insertOrUpdateMany(List<SpotEntity> cards) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(spotsTable, cards);
    });
  }

  Future<void> softDelete(String id) {
    return (update(spotsTable)..where((t) => t.id.equals(id)))
        .write(const SpotsTableCompanion(isDeleted: Value(true)));
  }
}

@DriftAccessor(tables: [CardImagesTable])
class CardImagesDao extends DatabaseAccessor<AppDatabase> with _$CardImagesDaoMixin {
  CardImagesDao(super.db);

  Future<void> addImage(String cardId, String relPath) {
    return into(cardImagesTable).insertOnConflictUpdate(
      CardImageEntity(cardId: cardId, relPath: relPath, createdAt: DateTime.now().toUtc()),
    );
  }

  Stream<List<String>> watchImages(String cardId) {
    return (select(cardImagesTable)
          ..where((t) => t.cardId.equals(cardId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map((r) => r.relPath).toList());
  }
}
