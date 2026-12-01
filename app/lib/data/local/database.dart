import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(tables: [
  TripsTable,
  FlightsTable,
  ParkingTable,
  CarRentalsTable,
  HotelsTable,
  SpotsTable,
  CardImagesTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Server-synced tables are a cache: drop and recreate them, the next fetch refills them.
        // card_images is LOCAL-ONLY (device file paths) and must never be dropped here.
        for (final table in allTables) {
          if (table == cardImagesTable) continue;
          await m.drop(table);
          await m.create(table);
        }
        if (from < 3) {
          await m.createTable(cardImagesTable);
        }
      },
    );
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'triphub',
    native: DriftNativeOptions(
      // Keep this exact path: existing installs store their photo links here.
      databasePath: () async => p.join((await getApplicationDocumentsDirectory()).path, 'triphub.sqlite'),
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
