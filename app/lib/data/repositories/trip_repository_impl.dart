import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../core/time/time_triplet.dart';
import '../../data/local/database.dart';
import '../../data/local/daos/trip_dao.dart';
import '../../data/remote/trip_api.dart';
import '../../data/remote/dto/trip_dto.dart';
import '../../domain/entities/checklist_item.dart';
import '../../domain/entities/trip.dart';
import '../../domain/repositories/trip_repository.dart';

part 'trip_repository_impl.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  return AppDatabase();
}

@Riverpod(keepAlive: true)
TripDao tripDao(Ref ref) {
  return TripDao(ref.watch(appDatabaseProvider));
}

@Riverpod(keepAlive: true)
TripRepository tripRepository(Ref ref) {
  return TripRepositoryImpl(
    api: ref.watch(tripApiProvider),
    dao: ref.watch(tripDaoProvider),
  );
}

class TripRepositoryImpl implements TripRepository {
  final TripApi api;
  final TripDao dao;

  TripRepositoryImpl({required this.api, required this.dao});

  Trip _mapEntityToDomain(TripEntity entity) {
    return Trip(
      tripId: entity.tripId,
      userId: entity.userId,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
      name: entity.name,
      destination: entity.destination,
      departureTime: entity.departureTime != null 
          ? TimeTriplet.fromJson(jsonDecode(entity.departureTime!)) 
          : null,
      arrivalTime: entity.arrivalTime != null 
          ? TimeTriplet.fromJson(jsonDecode(entity.arrivalTime!)) 
          : null,
      checklist: entity.checklist == null
          ? null
          : (jsonDecode(entity.checklist!) as List)
              .map((e) => ChecklistItem.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  TripEntity _mapDtoToEntity(TripDto dto) {
    return TripEntity(
      tripId: dto.tripId,
      userId: dto.userId,
      cardType: dto.cardType,
      createdAt: dto.createdAt,
      updatedAt: dto.updatedAt,
      schemaVersion: dto.schemaVersion,
      isDeleted: dto.isDeleted,
      deletedAt: null,
      name: dto.name,
      nameMeta: null,
      destination: dto.destination,
      destinationMeta: null,
      departureTime: dto.departureTime != null ? jsonEncode(dto.departureTime!.toJson()) : null,
      departureTimeMeta: null,
      arrivalTime: dto.arrivalTime != null ? jsonEncode(dto.arrivalTime!.toJson()) : null,
      arrivalTimeMeta: null,
      checklist: dto.checklist == null ? null : jsonEncode(dto.checklist!.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Stream<List<Trip>> watchTrips(String userId) {
    return dao.watchUserTrips(userId).map(
      (entities) => entities.map(_mapEntityToDomain).toList(),
    );
  }

  @override
  Future<void> fetchAndCacheTrips(String userId) async {
    // Basic implementation without handling sync state for now
    final paginated = await api.listTrips();
    final entities = paginated.data.map(_mapDtoToEntity).toList();
    await dao.insertOrUpdateMany(entities);
  }

  @override
  Future<void> createTrip(String userId, {
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  }) async {
    final opId = const Uuid().v4();
    final dto = TripCreateDto(
      name: name,
      destination: destination,
      departureTime: departureTime,
      arrivalTime: arrivalTime,
    );
    final response = await api.createTrip(dto, opId);
    await dao.insertOrUpdate(_mapDtoToEntity(response));
  }

  @override
  Future<void> updateTrip(String tripId, {
    String? name,
    String? destination,
    TimeTriplet? departureTime,
    TimeTriplet? arrivalTime,
  }) async {
    final opId = const Uuid().v4();
    final dto = TripUpdateDto(
      name: name,
      destination: destination,
      departureTime: departureTime,
      arrivalTime: arrivalTime,
    );
    final response = await api.updateTrip(tripId, dto, opId);
    await dao.insertOrUpdate(_mapDtoToEntity(response));
  }

  @override
  Future<void> updateChecklist(String tripId, List<ChecklistItem> items) async {
    final opId = const Uuid().v4();
    final response = await api.updateTrip(tripId, TripUpdateDto(checklist: items), opId);
    await dao.insertOrUpdate(_mapDtoToEntity(response));
  }

  @override
  Future<void> softDeleteTrip(String tripId) async {
    final opId = const Uuid().v4();
    final response = await api.softDeleteTrip(tripId, opId);
    await dao.insertOrUpdate(_mapDtoToEntity(response));
  }
}
