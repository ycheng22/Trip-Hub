import 'package:drift/drift.dart';

@DataClassName('TripEntity')
class TripsTable extends Table {
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  // Business fields
  TextColumn get name => text().nullable()();
  TextColumn get nameMeta => text().nullable()(); // JSON string of SourcedField

  TextColumn get destination => text().nullable()();
  TextColumn get destinationMeta => text().nullable()();

  TextColumn get departureTime => text().nullable()(); // JSON string of TimeTriplet
  TextColumn get departureTimeMeta => text().nullable()();

  TextColumn get arrivalTime => text().nullable()();
  TextColumn get arrivalTimeMeta => text().nullable()();

  // JSON list of checklist items; null = never customized
  TextColumn get checklist => text().nullable()();

  @override
  Set<Column> get primaryKey => {tripId};
}

@DataClassName('FlightEntity')
class FlightsTable extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get direction => text().nullable()();
  TextColumn get airline => text().nullable()();
  TextColumn get flightNumber => text().nullable()();
  TextColumn get confirmationCode => text().nullable()();
  TextColumn get departureAirport => text().nullable()();
  TextColumn get terminal => text().nullable()();
  TextColumn get gate => text().nullable()();
  TextColumn get scheduledDeparture => text().nullable()(); // JSON string
  TextColumn get arrivalAirport => text().nullable()();
  TextColumn get scheduledArrival => text().nullable()(); // JSON string
  TextColumn get seat => text().nullable()();
  TextColumn get boardingGroup => text().nullable()();
  BoolColumn get hasCheckedBag => boolean().nullable()();
  TextColumn get passengerNames => text().nullable()(); // JSON string list

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ParkingEntity')
class ParkingTable extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get lotName => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get spotNumber => text().nullable()();
  TextColumn get landmark => text().nullable()();
  TextColumn get entryTime => text().nullable()(); // JSON string
  TextColumn get exitTime => text().nullable()(); // JSON string
  RealColumn get dailyRate => real().nullable()();
  BoolColumn get hasShuttle => boolean().nullable()();
  TextColumn get shuttleFrequency => text().nullable()();
  BoolColumn get needsPhoneReservation => boolean().nullable()();
  TextColumn get shuttlePhone => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CarRentalEntity')
class CarRentalsTable extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get company => text().nullable()();
  TextColumn get confirmationCode => text().nullable()();
  TextColumn get pickupTime => text().nullable()(); // JSON string
  TextColumn get pickupAddress => text().nullable()();
  TextColumn get returnTime => text().nullable()(); // JSON string
  TextColumn get returnAddress => text().nullable()();
  TextColumn get carType => text().nullable()();
  BoolColumn get isAirportLocation => boolean().nullable()();
  TextColumn get phone => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HotelEntity')
class HotelsTable extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get hotelName => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get checkInTime => text().nullable()(); // JSON string
  TextColumn get checkOutTime => text().nullable()(); // JSON string
  TextColumn get phone => text().nullable()();
  TextColumn get confirmationCode => text().nullable()();
  BoolColumn get includesBreakfast => boolean().nullable()();
  BoolColumn get includesParking => boolean().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SpotEntity')
class SpotsTable extends Table {
  TextColumn get id => text()();
  TextColumn get tripId => text()();
  TextColumn get userId => text()();
  TextColumn get cardType => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get schemaVersion => integer().withDefault(const Constant(1))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get spotName => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get hasVisited => boolean().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local-only: original images attached to a card. Never synced; never dropped on migration
/// (the files live on this device, so this table cannot be rebuilt from the server).
@DataClassName('CardImageEntity')
class CardImagesTable extends Table {
  TextColumn get cardId => text()();
  TextColumn get relPath => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {cardId, relPath};
}
