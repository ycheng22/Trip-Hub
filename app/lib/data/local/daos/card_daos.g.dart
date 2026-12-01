// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_daos.dart';

// ignore_for_file: type=lint
mixin _$FlightDaoMixin on DatabaseAccessor<AppDatabase> {
  $FlightsTableTable get flightsTable => attachedDatabase.flightsTable;
  FlightDaoManager get managers => FlightDaoManager(this);
}

class FlightDaoManager {
  final _$FlightDaoMixin _db;
  FlightDaoManager(this._db);
  $$FlightsTableTableTableManager get flightsTable =>
      $$FlightsTableTableTableManager(_db.attachedDatabase, _db.flightsTable);
}

mixin _$ParkingDaoMixin on DatabaseAccessor<AppDatabase> {
  $ParkingTableTable get parkingTable => attachedDatabase.parkingTable;
  ParkingDaoManager get managers => ParkingDaoManager(this);
}

class ParkingDaoManager {
  final _$ParkingDaoMixin _db;
  ParkingDaoManager(this._db);
  $$ParkingTableTableTableManager get parkingTable =>
      $$ParkingTableTableTableManager(_db.attachedDatabase, _db.parkingTable);
}

mixin _$CarRentalDaoMixin on DatabaseAccessor<AppDatabase> {
  $CarRentalsTableTable get carRentalsTable => attachedDatabase.carRentalsTable;
  CarRentalDaoManager get managers => CarRentalDaoManager(this);
}

class CarRentalDaoManager {
  final _$CarRentalDaoMixin _db;
  CarRentalDaoManager(this._db);
  $$CarRentalsTableTableTableManager get carRentalsTable =>
      $$CarRentalsTableTableTableManager(
        _db.attachedDatabase,
        _db.carRentalsTable,
      );
}

mixin _$HotelDaoMixin on DatabaseAccessor<AppDatabase> {
  $HotelsTableTable get hotelsTable => attachedDatabase.hotelsTable;
  HotelDaoManager get managers => HotelDaoManager(this);
}

class HotelDaoManager {
  final _$HotelDaoMixin _db;
  HotelDaoManager(this._db);
  $$HotelsTableTableTableManager get hotelsTable =>
      $$HotelsTableTableTableManager(_db.attachedDatabase, _db.hotelsTable);
}

mixin _$SpotDaoMixin on DatabaseAccessor<AppDatabase> {
  $SpotsTableTable get spotsTable => attachedDatabase.spotsTable;
  SpotDaoManager get managers => SpotDaoManager(this);
}

class SpotDaoManager {
  final _$SpotDaoMixin _db;
  SpotDaoManager(this._db);
  $$SpotsTableTableTableManager get spotsTable =>
      $$SpotsTableTableTableManager(_db.attachedDatabase, _db.spotsTable);
}

mixin _$CardImagesDaoMixin on DatabaseAccessor<AppDatabase> {
  $CardImagesTableTable get cardImagesTable => attachedDatabase.cardImagesTable;
  CardImagesDaoManager get managers => CardImagesDaoManager(this);
}

class CardImagesDaoManager {
  final _$CardImagesDaoMixin _db;
  CardImagesDaoManager(this._db);
  $$CardImagesTableTableTableManager get cardImagesTable =>
      $$CardImagesTableTableTableManager(
        _db.attachedDatabase,
        _db.cardImagesTable,
      );
}
