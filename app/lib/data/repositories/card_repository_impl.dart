import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../core/time/time_triplet.dart';
import '../../data/local/database.dart';
import '../../data/local/daos/card_daos.dart';
import '../../data/remote/card_api.dart';
import '../../data/remote/dto/card_dtos.dart';
import '../../domain/entities/card.dart';
import '../../domain/repositories/card_repository.dart';
import '../../features/trips/providers/notification_provider.dart';
import '../../features/trips/services/notification_service.dart';
import '../../data/repositories/trip_repository_impl.dart' show appDatabaseProvider;

part 'card_repository_impl.g.dart';

@Riverpod(keepAlive: true)
FlightDao flightDao(Ref ref) => FlightDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
ParkingDao parkingDao(Ref ref) => ParkingDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
CarRentalDao carRentalDao(Ref ref) => CarRentalDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
HotelDao hotelDao(Ref ref) => HotelDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
SpotDao spotDao(Ref ref) => SpotDao(ref.watch(appDatabaseProvider));

@riverpod
CardImagesDao cardImagesDao(Ref ref) => CardImagesDao(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
CardRepository cardRepository(Ref ref) {
  return CardRepositoryImpl(
    api: ref.watch(cardApiProvider),
    flightDao: ref.watch(flightDaoProvider),
    parkingDao: ref.watch(parkingDaoProvider),
    carRentalDao: ref.watch(carRentalDaoProvider),
    hotelDao: ref.watch(hotelDaoProvider),
    spotDao: ref.watch(spotDaoProvider),
    notificationService: ref.watch(notificationServiceProvider),
  );
}

class CardRepositoryImpl implements CardRepository {
  final CardApi api;
  final FlightDao flightDao;
  final ParkingDao parkingDao;
  final CarRentalDao carRentalDao;
  final HotelDao hotelDao;
  final SpotDao spotDao;
  final NotificationService notificationService;

  CardRepositoryImpl({
    required this.api,
    required this.flightDao,
    required this.parkingDao,
    required this.carRentalDao,
    required this.hotelDao,
    required this.spotDao,
    required this.notificationService,
  });

  // Mappers Entity -> Domain
  FlightCard _mapFlightToDomain(FlightEntity e) => FlightCard(
        id: e.id, tripId: e.tripId, userId: e.userId, cardType: e.cardType,
        createdAt: e.createdAt, updatedAt: e.updatedAt, schemaVersion: e.schemaVersion, isDeleted: e.isDeleted,
        direction: e.direction, airline: e.airline, flightNumber: e.flightNumber, confirmationCode: e.confirmationCode,
        departureAirport: e.departureAirport, terminal: e.terminal, gate: e.gate,
        scheduledDeparture: e.scheduledDeparture != null ? TimeTriplet.fromJson(jsonDecode(e.scheduledDeparture!)) : null,
        arrivalAirport: e.arrivalAirport,
        scheduledArrival: e.scheduledArrival != null ? TimeTriplet.fromJson(jsonDecode(e.scheduledArrival!)) : null,
        seat: e.seat, boardingGroup: e.boardingGroup, hasCheckedBag: e.hasCheckedBag,
        passengerNames: e.passengerNames != null ? List<String>.from(jsonDecode(e.passengerNames!)) : null,
      );

  ParkingCard _mapParkingToDomain(ParkingEntity e) => ParkingCard(
        id: e.id, tripId: e.tripId, userId: e.userId, cardType: e.cardType,
        createdAt: e.createdAt, updatedAt: e.updatedAt, schemaVersion: e.schemaVersion, isDeleted: e.isDeleted,
        lotName: e.lotName, address: e.address, spotNumber: e.spotNumber, landmark: e.landmark,
        entryTime: e.entryTime != null ? TimeTriplet.fromJson(jsonDecode(e.entryTime!)) : null,
        exitTime: e.exitTime != null ? TimeTriplet.fromJson(jsonDecode(e.exitTime!)) : null,
        dailyRate: e.dailyRate, hasShuttle: e.hasShuttle, shuttleFrequency: e.shuttleFrequency,
        needsPhoneReservation: e.needsPhoneReservation, shuttlePhone: e.shuttlePhone,
      );

  CarRentalCard _mapRentalToDomain(CarRentalEntity e) => CarRentalCard(
        id: e.id, tripId: e.tripId, userId: e.userId, cardType: e.cardType,
        createdAt: e.createdAt, updatedAt: e.updatedAt, schemaVersion: e.schemaVersion, isDeleted: e.isDeleted,
        company: e.company, confirmationCode: e.confirmationCode,
        pickupTime: e.pickupTime != null ? TimeTriplet.fromJson(jsonDecode(e.pickupTime!)) : null,
        pickupAddress: e.pickupAddress,
        returnTime: e.returnTime != null ? TimeTriplet.fromJson(jsonDecode(e.returnTime!)) : null,
        returnAddress: e.returnAddress, carType: e.carType, isAirportLocation: e.isAirportLocation, phone: e.phone,
      );

  HotelCard _mapHotelToDomain(HotelEntity e) => HotelCard(
        id: e.id, tripId: e.tripId, userId: e.userId, cardType: e.cardType,
        createdAt: e.createdAt, updatedAt: e.updatedAt, schemaVersion: e.schemaVersion, isDeleted: e.isDeleted,
        hotelName: e.hotelName, address: e.address,
        checkInTime: e.checkInTime != null ? TimeTriplet.fromJson(jsonDecode(e.checkInTime!)) : null,
        checkOutTime: e.checkOutTime != null ? TimeTriplet.fromJson(jsonDecode(e.checkOutTime!)) : null,
        phone: e.phone, confirmationCode: e.confirmationCode, includesBreakfast: e.includesBreakfast, includesParking: e.includesParking,
      );

  SpotCard _mapSpotToDomain(SpotEntity e) => SpotCard(
        id: e.id, tripId: e.tripId, userId: e.userId, cardType: e.cardType,
        createdAt: e.createdAt, updatedAt: e.updatedAt, schemaVersion: e.schemaVersion, isDeleted: e.isDeleted,
        spotName: e.spotName, address: e.address, category: e.category, notes: e.notes, hasVisited: e.hasVisited,
      );

  // Mappers DTO -> Entity
  FlightEntity _mapFlightDtoToEntity(FlightDto dto) => FlightEntity(
        id: dto.id, tripId: dto.tripId, userId: dto.userId, cardType: dto.cardType,
        createdAt: dto.createdAt, updatedAt: dto.updatedAt, schemaVersion: dto.schemaVersion, isDeleted: dto.isDeleted,
        direction: dto.direction, airline: dto.airline, flightNumber: dto.flightNumber, confirmationCode: dto.confirmationCode,
        departureAirport: dto.departureAirport, terminal: dto.terminal, gate: dto.gate,
        scheduledDeparture: dto.scheduledDeparture != null ? jsonEncode(dto.scheduledDeparture!.toJson()) : null,
        arrivalAirport: dto.arrivalAirport,
        scheduledArrival: dto.scheduledArrival != null ? jsonEncode(dto.scheduledArrival!.toJson()) : null,
        seat: dto.seat, boardingGroup: dto.boardingGroup, hasCheckedBag: dto.hasCheckedBag,
        passengerNames: dto.passengerNames != null ? jsonEncode(dto.passengerNames) : null,
      );

  ParkingEntity _mapParkingDtoToEntity(ParkingDto dto) => ParkingEntity(
        id: dto.id, tripId: dto.tripId, userId: dto.userId, cardType: dto.cardType,
        createdAt: dto.createdAt, updatedAt: dto.updatedAt, schemaVersion: dto.schemaVersion, isDeleted: dto.isDeleted,
        lotName: dto.lotName, address: dto.address, spotNumber: dto.spotNumber, landmark: dto.landmark,
        entryTime: dto.entryTime != null ? jsonEncode(dto.entryTime!.toJson()) : null,
        exitTime: dto.exitTime != null ? jsonEncode(dto.exitTime!.toJson()) : null,
        dailyRate: dto.dailyRate, hasShuttle: dto.hasShuttle, shuttleFrequency: dto.shuttleFrequency,
        needsPhoneReservation: dto.needsPhoneReservation, shuttlePhone: dto.shuttlePhone,
      );

  CarRentalEntity _mapRentalDtoToEntity(CarRentalDto dto) => CarRentalEntity(
        id: dto.id, tripId: dto.tripId, userId: dto.userId, cardType: dto.cardType,
        createdAt: dto.createdAt, updatedAt: dto.updatedAt, schemaVersion: dto.schemaVersion, isDeleted: dto.isDeleted,
        company: dto.company, confirmationCode: dto.confirmationCode,
        pickupTime: dto.pickupTime != null ? jsonEncode(dto.pickupTime!.toJson()) : null,
        pickupAddress: dto.pickupAddress,
        returnTime: dto.returnTime != null ? jsonEncode(dto.returnTime!.toJson()) : null,
        returnAddress: dto.returnAddress, carType: dto.carType, isAirportLocation: dto.isAirportLocation, phone: dto.phone,
      );

  HotelEntity _mapHotelDtoToEntity(HotelDto dto) => HotelEntity(
        id: dto.id, tripId: dto.tripId, userId: dto.userId, cardType: dto.cardType,
        createdAt: dto.createdAt, updatedAt: dto.updatedAt, schemaVersion: dto.schemaVersion, isDeleted: dto.isDeleted,
        hotelName: dto.hotelName, address: dto.address,
        checkInTime: dto.checkInTime != null ? jsonEncode(dto.checkInTime!.toJson()) : null,
        checkOutTime: dto.checkOutTime != null ? jsonEncode(dto.checkOutTime!.toJson()) : null,
        phone: dto.phone, confirmationCode: dto.confirmationCode, includesBreakfast: dto.includesBreakfast, includesParking: dto.includesParking,
      );

  SpotEntity _mapSpotDtoToEntity(SpotDto dto) => SpotEntity(
        id: dto.id, tripId: dto.tripId, userId: dto.userId, cardType: dto.cardType,
        createdAt: dto.createdAt, updatedAt: dto.updatedAt, schemaVersion: dto.schemaVersion, isDeleted: dto.isDeleted,
        spotName: dto.spotName, address: dto.address, category: dto.category, notes: dto.notes, hasVisited: dto.hasVisited,
      );

  @override
  Stream<List<TripCard>> watchTripCards(String tripId) {
    return Rx.combineLatest5<List<FlightEntity>, List<ParkingEntity>, List<CarRentalEntity>, List<HotelEntity>, List<SpotEntity>, List<TripCard>>(
      flightDao.watchTripFlights(tripId),
      parkingDao.watchTripParking(tripId),
      carRentalDao.watchTripRentals(tripId),
      hotelDao.watchTripHotels(tripId),
      spotDao.watchTripSpots(tripId),
      (flights, parking, rentals, hotels, spots) {
        final List<TripCard> allCards = [];
        allCards.addAll(flights.map(_mapFlightToDomain));
        allCards.addAll(parking.map(_mapParkingToDomain));
        allCards.addAll(rentals.map(_mapRentalToDomain));
        allCards.addAll(hotels.map(_mapHotelToDomain));
        allCards.addAll(spots.map(_mapSpotToDomain));
        return allCards;
      },
    );
  }

  @override
  Future<void> fetchAndCacheCards(String tripId) async {
    final flightsResponse = await api.listFlights(tripId);
    await flightDao.insertOrUpdateMany(flightsResponse.data.map(_mapFlightDtoToEntity).toList());

    final parkingResponse = await api.listParking(tripId);
    await parkingDao.insertOrUpdateMany(parkingResponse.data.map(_mapParkingDtoToEntity).toList());

    final rentalsResponse = await api.listRentals(tripId);
    await carRentalDao.insertOrUpdateMany(rentalsResponse.data.map(_mapRentalDtoToEntity).toList());

    final hotelsResponse = await api.listHotels(tripId);
    await hotelDao.insertOrUpdateMany(hotelsResponse.data.map(_mapHotelDtoToEntity).toList());

    final spotsResponse = await api.listSpots(tripId);
    await spotDao.insertOrUpdateMany(spotsResponse.data.map(_mapSpotDtoToEntity).toList());
  }

  @override
  Future<String> saveFlight(String tripId, FlightCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString(); // Use a proper UUID in prod
    final isUpdate = card.id.isNotEmpty;
    
    final FlightDto response;
    if (isUpdate) {
      final dto = FlightUpdateDto(
        direction: card.direction, airline: card.airline, flightNumber: card.flightNumber,
        confirmationCode: card.confirmationCode, departureAirport: card.departureAirport,
        terminal: card.terminal, gate: card.gate, scheduledDeparture: card.scheduledDeparture,
        arrivalAirport: card.arrivalAirport, scheduledArrival: card.scheduledArrival,
        seat: card.seat, boardingGroup: card.boardingGroup, hasCheckedBag: card.hasCheckedBag,
        passengerNames: card.passengerNames,
      );
      response = await api.updateFlight(tripId, card.id, dto, opId);
    } else {
      final createDto = FlightCreateDto(
        direction: card.direction, airline: card.airline, flightNumber: card.flightNumber,
        confirmationCode: card.confirmationCode, departureAirport: card.departureAirport,
        terminal: card.terminal, gate: card.gate, scheduledDeparture: card.scheduledDeparture,
        arrivalAirport: card.arrivalAirport, scheduledArrival: card.scheduledArrival,
        seat: card.seat, boardingGroup: card.boardingGroup, hasCheckedBag: card.hasCheckedBag,
        passengerNames: card.passengerNames,
      );
      response = await api.createFlight(tripId, createDto, opId);
    }
    await flightDao.insertOrUpdate(_mapFlightDtoToEntity(response));
    await notificationService.scheduleForCard(card.copyWith(id: response.id));
    return response.id;
  }

  @override
  Future<String> saveParking(String tripId, ParkingCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString();
    final isUpdate = card.id.isNotEmpty;
    
    final ParkingDto response;
    if (isUpdate) {
      final dto = ParkingUpdateDto(
        lotName: card.lotName, address: card.address, spotNumber: card.spotNumber,
        landmark: card.landmark, entryTime: card.entryTime, exitTime: card.exitTime,
        dailyRate: card.dailyRate, hasShuttle: card.hasShuttle, shuttleFrequency: card.shuttleFrequency,
        needsPhoneReservation: card.needsPhoneReservation, shuttlePhone: card.shuttlePhone,
      );
      response = await api.updateParking(tripId, card.id, dto, opId);
    } else {
      final createDto = ParkingCreateDto(
        lotName: card.lotName, address: card.address, spotNumber: card.spotNumber,
        landmark: card.landmark, entryTime: card.entryTime, exitTime: card.exitTime,
        dailyRate: card.dailyRate, hasShuttle: card.hasShuttle, shuttleFrequency: card.shuttleFrequency,
        needsPhoneReservation: card.needsPhoneReservation, shuttlePhone: card.shuttlePhone,
      );
      response = await api.createParking(tripId, createDto, opId);
    }
    await parkingDao.insertOrUpdate(_mapParkingDtoToEntity(response));
    await notificationService.scheduleForCard(card.copyWith(id: response.id));
    return response.id;
  }

  @override
  Future<void> saveCarRental(String tripId, CarRentalCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString();
    final isUpdate = card.id.isNotEmpty;
    
    final CarRentalDto response;
    if (isUpdate) {
      final dto = CarRentalUpdateDto(
        company: card.company, confirmationCode: card.confirmationCode, pickupTime: card.pickupTime,
        pickupAddress: card.pickupAddress, returnTime: card.returnTime, returnAddress: card.returnAddress,
        carType: card.carType, isAirportLocation: card.isAirportLocation, phone: card.phone,
      );
      response = await api.updateRental(tripId, card.id, dto, opId);
    } else {
      final createDto = CarRentalCreateDto(
        company: card.company, confirmationCode: card.confirmationCode, pickupTime: card.pickupTime,
        pickupAddress: card.pickupAddress, returnTime: card.returnTime, returnAddress: card.returnAddress,
        carType: card.carType, isAirportLocation: card.isAirportLocation, phone: card.phone,
      );
      response = await api.createRental(tripId, createDto, opId);
    }
    await carRentalDao.insertOrUpdate(_mapRentalDtoToEntity(response));
    await notificationService.scheduleForCard(card.copyWith(id: response.id));
  }

  @override
  Future<void> saveHotel(String tripId, HotelCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString();
    final isUpdate = card.id.isNotEmpty;
    
    final HotelDto response;
    if (isUpdate) {
      final dto = HotelUpdateDto(
        hotelName: card.hotelName, address: card.address, checkInTime: card.checkInTime,
        checkOutTime: card.checkOutTime, phone: card.phone, confirmationCode: card.confirmationCode,
        includesBreakfast: card.includesBreakfast, includesParking: card.includesParking,
      );
      response = await api.updateHotel(tripId, card.id, dto, opId);
    } else {
      final createDto = HotelCreateDto(
        hotelName: card.hotelName, address: card.address, checkInTime: card.checkInTime,
        checkOutTime: card.checkOutTime, phone: card.phone, confirmationCode: card.confirmationCode,
        includesBreakfast: card.includesBreakfast, includesParking: card.includesParking,
      );
      response = await api.createHotel(tripId, createDto, opId);
    }
    await hotelDao.insertOrUpdate(_mapHotelDtoToEntity(response));
    await notificationService.scheduleForCard(card.copyWith(id: response.id));
  }

  @override
  Future<void> saveSpot(String tripId, SpotCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString();
    final isUpdate = card.id.isNotEmpty;
    
    final SpotDto response;
    if (isUpdate) {
      final dto = SpotUpdateDto(
        spotName: card.spotName, address: card.address, category: card.category,
        notes: card.notes, hasVisited: card.hasVisited,
      );
      response = await api.updateSpot(tripId, card.id, dto, opId);
    } else {
      final createDto = SpotCreateDto(
        spotName: card.spotName, address: card.address, category: card.category,
        notes: card.notes, hasVisited: card.hasVisited,
      );
      response = await api.createSpot(tripId, createDto, opId);
    }
    await spotDao.insertOrUpdate(_mapSpotDtoToEntity(response));
    await notificationService.scheduleForCard(card.copyWith(id: response.id));
  }

  @override
  Future<void> deleteCard(String tripId, TripCard card) async {
    final opId = DateTime.now().millisecondsSinceEpoch.toString();
    if (card is FlightCard) {
      await api.softDeleteFlight(tripId, card.id, opId);
      await flightDao.softDelete(card.id);
    } else if (card is ParkingCard) {
      await api.softDeleteParking(tripId, card.id, opId);
      await parkingDao.softDelete(card.id);
    } else if (card is CarRentalCard) {
      await api.softDeleteRental(tripId, card.id, opId);
      await carRentalDao.softDelete(card.id);
    } else if (card is HotelCard) {
      await api.softDeleteHotel(tripId, card.id, opId);
      await hotelDao.softDelete(card.id);
    } else if (card is SpotCard) {
      await api.softDeleteSpot(tripId, card.id, opId);
      await spotDao.softDelete(card.id);
    }
    await notificationService.cancelNotificationsForCard(card.id);
  }
}
