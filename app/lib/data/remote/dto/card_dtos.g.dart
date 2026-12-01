// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FlightDto _$FlightDtoFromJson(Map<String, dynamic> json) => _FlightDto(
  id: json['id'] as String,
  tripId: json['tripId'] as String,
  userId: json['userId'] as String,
  cardType: json['cardType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  isDeleted: json['isDeleted'] as bool,
  direction: json['direction'] as String?,
  airline: json['airline'] as String?,
  flightNumber: json['flightNumber'] as String?,
  confirmationCode: json['confirmationCode'] as String?,
  departureAirport: json['departureAirport'] as String?,
  terminal: json['terminal'] as String?,
  gate: json['gate'] as String?,
  scheduledDeparture: json['scheduledDeparture'] == null
      ? null
      : TimeTriplet.fromJson(
          json['scheduledDeparture'] as Map<String, dynamic>,
        ),
  arrivalAirport: json['arrivalAirport'] as String?,
  scheduledArrival: json['scheduledArrival'] == null
      ? null
      : TimeTriplet.fromJson(json['scheduledArrival'] as Map<String, dynamic>),
  seat: json['seat'] as String?,
  boardingGroup: json['boardingGroup'] as String?,
  hasCheckedBag: json['hasCheckedBag'] as bool?,
  passengerNames: (json['passengerNames'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$FlightDtoToJson(_FlightDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'userId': instance.userId,
      'cardType': instance.cardType,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'schemaVersion': instance.schemaVersion,
      'isDeleted': instance.isDeleted,
      'direction': instance.direction,
      'airline': instance.airline,
      'flightNumber': instance.flightNumber,
      'confirmationCode': instance.confirmationCode,
      'departureAirport': instance.departureAirport,
      'terminal': instance.terminal,
      'gate': instance.gate,
      'scheduledDeparture': instance.scheduledDeparture,
      'arrivalAirport': instance.arrivalAirport,
      'scheduledArrival': instance.scheduledArrival,
      'seat': instance.seat,
      'boardingGroup': instance.boardingGroup,
      'hasCheckedBag': instance.hasCheckedBag,
      'passengerNames': instance.passengerNames,
    };

_PaginatedFlightDto _$PaginatedFlightDtoFromJson(Map<String, dynamic> json) =>
    _PaginatedFlightDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => FlightDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedFlightDtoToJson(_PaginatedFlightDto instance) =>
    <String, dynamic>{'data': instance.data, 'count': instance.count};

_FlightCreateDto _$FlightCreateDtoFromJson(Map<String, dynamic> json) =>
    _FlightCreateDto(
      direction: json['direction'] as String?,
      airline: json['airline'] as String?,
      flightNumber: json['flightNumber'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      departureAirport: json['departureAirport'] as String?,
      terminal: json['terminal'] as String?,
      gate: json['gate'] as String?,
      scheduledDeparture: json['scheduledDeparture'] == null
          ? null
          : TimeTriplet.fromJson(
              json['scheduledDeparture'] as Map<String, dynamic>,
            ),
      arrivalAirport: json['arrivalAirport'] as String?,
      scheduledArrival: json['scheduledArrival'] == null
          ? null
          : TimeTriplet.fromJson(
              json['scheduledArrival'] as Map<String, dynamic>,
            ),
      seat: json['seat'] as String?,
      boardingGroup: json['boardingGroup'] as String?,
      hasCheckedBag: json['hasCheckedBag'] as bool?,
      passengerNames: (json['passengerNames'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FlightCreateDtoToJson(_FlightCreateDto instance) =>
    <String, dynamic>{
      'direction': instance.direction,
      'airline': instance.airline,
      'flightNumber': instance.flightNumber,
      'confirmationCode': instance.confirmationCode,
      'departureAirport': instance.departureAirport,
      'terminal': instance.terminal,
      'gate': instance.gate,
      'scheduledDeparture': instance.scheduledDeparture,
      'arrivalAirport': instance.arrivalAirport,
      'scheduledArrival': instance.scheduledArrival,
      'seat': instance.seat,
      'boardingGroup': instance.boardingGroup,
      'hasCheckedBag': instance.hasCheckedBag,
      'passengerNames': instance.passengerNames,
    };

_FlightUpdateDto _$FlightUpdateDtoFromJson(Map<String, dynamic> json) =>
    _FlightUpdateDto(
      direction: json['direction'] as String?,
      airline: json['airline'] as String?,
      flightNumber: json['flightNumber'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      departureAirport: json['departureAirport'] as String?,
      terminal: json['terminal'] as String?,
      gate: json['gate'] as String?,
      scheduledDeparture: json['scheduledDeparture'] == null
          ? null
          : TimeTriplet.fromJson(
              json['scheduledDeparture'] as Map<String, dynamic>,
            ),
      arrivalAirport: json['arrivalAirport'] as String?,
      scheduledArrival: json['scheduledArrival'] == null
          ? null
          : TimeTriplet.fromJson(
              json['scheduledArrival'] as Map<String, dynamic>,
            ),
      seat: json['seat'] as String?,
      boardingGroup: json['boardingGroup'] as String?,
      hasCheckedBag: json['hasCheckedBag'] as bool?,
      passengerNames: (json['passengerNames'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FlightUpdateDtoToJson(_FlightUpdateDto instance) =>
    <String, dynamic>{
      'direction': instance.direction,
      'airline': instance.airline,
      'flightNumber': instance.flightNumber,
      'confirmationCode': instance.confirmationCode,
      'departureAirport': instance.departureAirport,
      'terminal': instance.terminal,
      'gate': instance.gate,
      'scheduledDeparture': instance.scheduledDeparture,
      'arrivalAirport': instance.arrivalAirport,
      'scheduledArrival': instance.scheduledArrival,
      'seat': instance.seat,
      'boardingGroup': instance.boardingGroup,
      'hasCheckedBag': instance.hasCheckedBag,
      'passengerNames': instance.passengerNames,
    };

_ApiFlightResponseDto _$ApiFlightResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ApiFlightResponseDto(
  data: FlightDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApiFlightResponseDtoToJson(
  _ApiFlightResponseDto instance,
) => <String, dynamic>{'data': instance.data};

_ParkingDto _$ParkingDtoFromJson(Map<String, dynamic> json) => _ParkingDto(
  id: json['id'] as String,
  tripId: json['tripId'] as String,
  userId: json['userId'] as String,
  cardType: json['cardType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  isDeleted: json['isDeleted'] as bool,
  lotName: json['lotName'] as String?,
  address: json['address'] as String?,
  spotNumber: json['spotNumber'] as String?,
  landmark: json['landmark'] as String?,
  entryTime: json['entryTime'] == null
      ? null
      : TimeTriplet.fromJson(json['entryTime'] as Map<String, dynamic>),
  exitTime: json['exitTime'] == null
      ? null
      : TimeTriplet.fromJson(json['exitTime'] as Map<String, dynamic>),
  dailyRate: (json['dailyRate'] as num?)?.toDouble(),
  hasShuttle: json['hasShuttle'] as bool?,
  shuttleFrequency: json['shuttleFrequency'] as String?,
  needsPhoneReservation: json['needsPhoneReservation'] as bool?,
  shuttlePhone: json['shuttlePhone'] as String?,
);

Map<String, dynamic> _$ParkingDtoToJson(_ParkingDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'userId': instance.userId,
      'cardType': instance.cardType,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'schemaVersion': instance.schemaVersion,
      'isDeleted': instance.isDeleted,
      'lotName': instance.lotName,
      'address': instance.address,
      'spotNumber': instance.spotNumber,
      'landmark': instance.landmark,
      'entryTime': instance.entryTime,
      'exitTime': instance.exitTime,
      'dailyRate': instance.dailyRate,
      'hasShuttle': instance.hasShuttle,
      'shuttleFrequency': instance.shuttleFrequency,
      'needsPhoneReservation': instance.needsPhoneReservation,
      'shuttlePhone': instance.shuttlePhone,
    };

_PaginatedParkingDto _$PaginatedParkingDtoFromJson(Map<String, dynamic> json) =>
    _PaginatedParkingDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => ParkingDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedParkingDtoToJson(
  _PaginatedParkingDto instance,
) => <String, dynamic>{'data': instance.data, 'count': instance.count};

_ParkingCreateDto _$ParkingCreateDtoFromJson(Map<String, dynamic> json) =>
    _ParkingCreateDto(
      lotName: json['lotName'] as String?,
      address: json['address'] as String?,
      spotNumber: json['spotNumber'] as String?,
      landmark: json['landmark'] as String?,
      entryTime: json['entryTime'] == null
          ? null
          : TimeTriplet.fromJson(json['entryTime'] as Map<String, dynamic>),
      exitTime: json['exitTime'] == null
          ? null
          : TimeTriplet.fromJson(json['exitTime'] as Map<String, dynamic>),
      dailyRate: (json['dailyRate'] as num?)?.toDouble(),
      hasShuttle: json['hasShuttle'] as bool?,
      shuttleFrequency: json['shuttleFrequency'] as String?,
      needsPhoneReservation: json['needsPhoneReservation'] as bool?,
      shuttlePhone: json['shuttlePhone'] as String?,
    );

Map<String, dynamic> _$ParkingCreateDtoToJson(_ParkingCreateDto instance) =>
    <String, dynamic>{
      'lotName': instance.lotName,
      'address': instance.address,
      'spotNumber': instance.spotNumber,
      'landmark': instance.landmark,
      'entryTime': instance.entryTime,
      'exitTime': instance.exitTime,
      'dailyRate': instance.dailyRate,
      'hasShuttle': instance.hasShuttle,
      'shuttleFrequency': instance.shuttleFrequency,
      'needsPhoneReservation': instance.needsPhoneReservation,
      'shuttlePhone': instance.shuttlePhone,
    };

_ParkingUpdateDto _$ParkingUpdateDtoFromJson(Map<String, dynamic> json) =>
    _ParkingUpdateDto(
      lotName: json['lotName'] as String?,
      address: json['address'] as String?,
      spotNumber: json['spotNumber'] as String?,
      landmark: json['landmark'] as String?,
      entryTime: json['entryTime'] == null
          ? null
          : TimeTriplet.fromJson(json['entryTime'] as Map<String, dynamic>),
      exitTime: json['exitTime'] == null
          ? null
          : TimeTriplet.fromJson(json['exitTime'] as Map<String, dynamic>),
      dailyRate: (json['dailyRate'] as num?)?.toDouble(),
      hasShuttle: json['hasShuttle'] as bool?,
      shuttleFrequency: json['shuttleFrequency'] as String?,
      needsPhoneReservation: json['needsPhoneReservation'] as bool?,
      shuttlePhone: json['shuttlePhone'] as String?,
    );

Map<String, dynamic> _$ParkingUpdateDtoToJson(_ParkingUpdateDto instance) =>
    <String, dynamic>{
      'lotName': instance.lotName,
      'address': instance.address,
      'spotNumber': instance.spotNumber,
      'landmark': instance.landmark,
      'entryTime': instance.entryTime,
      'exitTime': instance.exitTime,
      'dailyRate': instance.dailyRate,
      'hasShuttle': instance.hasShuttle,
      'shuttleFrequency': instance.shuttleFrequency,
      'needsPhoneReservation': instance.needsPhoneReservation,
      'shuttlePhone': instance.shuttlePhone,
    };

_ApiParkingResponseDto _$ApiParkingResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ApiParkingResponseDto(
  data: ParkingDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApiParkingResponseDtoToJson(
  _ApiParkingResponseDto instance,
) => <String, dynamic>{'data': instance.data};

_CarRentalDto _$CarRentalDtoFromJson(Map<String, dynamic> json) =>
    _CarRentalDto(
      id: json['id'] as String,
      tripId: json['tripId'] as String,
      userId: json['userId'] as String,
      cardType: json['cardType'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      schemaVersion: (json['schemaVersion'] as num).toInt(),
      isDeleted: json['isDeleted'] as bool,
      company: json['company'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      pickupTime: json['pickupTime'] == null
          ? null
          : TimeTriplet.fromJson(json['pickupTime'] as Map<String, dynamic>),
      pickupAddress: json['pickupAddress'] as String?,
      returnTime: json['returnTime'] == null
          ? null
          : TimeTriplet.fromJson(json['returnTime'] as Map<String, dynamic>),
      returnAddress: json['returnAddress'] as String?,
      carType: json['carType'] as String?,
      isAirportLocation: json['isAirportLocation'] as bool?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$CarRentalDtoToJson(_CarRentalDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'userId': instance.userId,
      'cardType': instance.cardType,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'schemaVersion': instance.schemaVersion,
      'isDeleted': instance.isDeleted,
      'company': instance.company,
      'confirmationCode': instance.confirmationCode,
      'pickupTime': instance.pickupTime,
      'pickupAddress': instance.pickupAddress,
      'returnTime': instance.returnTime,
      'returnAddress': instance.returnAddress,
      'carType': instance.carType,
      'isAirportLocation': instance.isAirportLocation,
      'phone': instance.phone,
    };

_PaginatedCarRentalDto _$PaginatedCarRentalDtoFromJson(
  Map<String, dynamic> json,
) => _PaginatedCarRentalDto(
  data: (json['data'] as List<dynamic>)
      .map((e) => CarRentalDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  count: (json['count'] as num).toInt(),
);

Map<String, dynamic> _$PaginatedCarRentalDtoToJson(
  _PaginatedCarRentalDto instance,
) => <String, dynamic>{'data': instance.data, 'count': instance.count};

_CarRentalCreateDto _$CarRentalCreateDtoFromJson(Map<String, dynamic> json) =>
    _CarRentalCreateDto(
      company: json['company'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      pickupTime: json['pickupTime'] == null
          ? null
          : TimeTriplet.fromJson(json['pickupTime'] as Map<String, dynamic>),
      pickupAddress: json['pickupAddress'] as String?,
      returnTime: json['returnTime'] == null
          ? null
          : TimeTriplet.fromJson(json['returnTime'] as Map<String, dynamic>),
      returnAddress: json['returnAddress'] as String?,
      carType: json['carType'] as String?,
      isAirportLocation: json['isAirportLocation'] as bool?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$CarRentalCreateDtoToJson(_CarRentalCreateDto instance) =>
    <String, dynamic>{
      'company': instance.company,
      'confirmationCode': instance.confirmationCode,
      'pickupTime': instance.pickupTime,
      'pickupAddress': instance.pickupAddress,
      'returnTime': instance.returnTime,
      'returnAddress': instance.returnAddress,
      'carType': instance.carType,
      'isAirportLocation': instance.isAirportLocation,
      'phone': instance.phone,
    };

_CarRentalUpdateDto _$CarRentalUpdateDtoFromJson(Map<String, dynamic> json) =>
    _CarRentalUpdateDto(
      company: json['company'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      pickupTime: json['pickupTime'] == null
          ? null
          : TimeTriplet.fromJson(json['pickupTime'] as Map<String, dynamic>),
      pickupAddress: json['pickupAddress'] as String?,
      returnTime: json['returnTime'] == null
          ? null
          : TimeTriplet.fromJson(json['returnTime'] as Map<String, dynamic>),
      returnAddress: json['returnAddress'] as String?,
      carType: json['carType'] as String?,
      isAirportLocation: json['isAirportLocation'] as bool?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$CarRentalUpdateDtoToJson(_CarRentalUpdateDto instance) =>
    <String, dynamic>{
      'company': instance.company,
      'confirmationCode': instance.confirmationCode,
      'pickupTime': instance.pickupTime,
      'pickupAddress': instance.pickupAddress,
      'returnTime': instance.returnTime,
      'returnAddress': instance.returnAddress,
      'carType': instance.carType,
      'isAirportLocation': instance.isAirportLocation,
      'phone': instance.phone,
    };

_ApiCarRentalResponseDto _$ApiCarRentalResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ApiCarRentalResponseDto(
  data: CarRentalDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApiCarRentalResponseDtoToJson(
  _ApiCarRentalResponseDto instance,
) => <String, dynamic>{'data': instance.data};

_HotelDto _$HotelDtoFromJson(Map<String, dynamic> json) => _HotelDto(
  id: json['id'] as String,
  tripId: json['tripId'] as String,
  userId: json['userId'] as String,
  cardType: json['cardType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  isDeleted: json['isDeleted'] as bool,
  hotelName: json['hotelName'] as String?,
  address: json['address'] as String?,
  checkInTime: json['checkInTime'] == null
      ? null
      : TimeTriplet.fromJson(json['checkInTime'] as Map<String, dynamic>),
  checkOutTime: json['checkOutTime'] == null
      ? null
      : TimeTriplet.fromJson(json['checkOutTime'] as Map<String, dynamic>),
  phone: json['phone'] as String?,
  confirmationCode: json['confirmationCode'] as String?,
  includesBreakfast: json['includesBreakfast'] as bool?,
  includesParking: json['includesParking'] as bool?,
);

Map<String, dynamic> _$HotelDtoToJson(_HotelDto instance) => <String, dynamic>{
  'id': instance.id,
  'tripId': instance.tripId,
  'userId': instance.userId,
  'cardType': instance.cardType,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'schemaVersion': instance.schemaVersion,
  'isDeleted': instance.isDeleted,
  'hotelName': instance.hotelName,
  'address': instance.address,
  'checkInTime': instance.checkInTime,
  'checkOutTime': instance.checkOutTime,
  'phone': instance.phone,
  'confirmationCode': instance.confirmationCode,
  'includesBreakfast': instance.includesBreakfast,
  'includesParking': instance.includesParking,
};

_PaginatedHotelDto _$PaginatedHotelDtoFromJson(Map<String, dynamic> json) =>
    _PaginatedHotelDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => HotelDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedHotelDtoToJson(_PaginatedHotelDto instance) =>
    <String, dynamic>{'data': instance.data, 'count': instance.count};

_HotelCreateDto _$HotelCreateDtoFromJson(Map<String, dynamic> json) =>
    _HotelCreateDto(
      hotelName: json['hotelName'] as String?,
      address: json['address'] as String?,
      checkInTime: json['checkInTime'] == null
          ? null
          : TimeTriplet.fromJson(json['checkInTime'] as Map<String, dynamic>),
      checkOutTime: json['checkOutTime'] == null
          ? null
          : TimeTriplet.fromJson(json['checkOutTime'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      includesBreakfast: json['includesBreakfast'] as bool?,
      includesParking: json['includesParking'] as bool?,
    );

Map<String, dynamic> _$HotelCreateDtoToJson(_HotelCreateDto instance) =>
    <String, dynamic>{
      'hotelName': instance.hotelName,
      'address': instance.address,
      'checkInTime': instance.checkInTime,
      'checkOutTime': instance.checkOutTime,
      'phone': instance.phone,
      'confirmationCode': instance.confirmationCode,
      'includesBreakfast': instance.includesBreakfast,
      'includesParking': instance.includesParking,
    };

_HotelUpdateDto _$HotelUpdateDtoFromJson(Map<String, dynamic> json) =>
    _HotelUpdateDto(
      hotelName: json['hotelName'] as String?,
      address: json['address'] as String?,
      checkInTime: json['checkInTime'] == null
          ? null
          : TimeTriplet.fromJson(json['checkInTime'] as Map<String, dynamic>),
      checkOutTime: json['checkOutTime'] == null
          ? null
          : TimeTriplet.fromJson(json['checkOutTime'] as Map<String, dynamic>),
      phone: json['phone'] as String?,
      confirmationCode: json['confirmationCode'] as String?,
      includesBreakfast: json['includesBreakfast'] as bool?,
      includesParking: json['includesParking'] as bool?,
    );

Map<String, dynamic> _$HotelUpdateDtoToJson(_HotelUpdateDto instance) =>
    <String, dynamic>{
      'hotelName': instance.hotelName,
      'address': instance.address,
      'checkInTime': instance.checkInTime,
      'checkOutTime': instance.checkOutTime,
      'phone': instance.phone,
      'confirmationCode': instance.confirmationCode,
      'includesBreakfast': instance.includesBreakfast,
      'includesParking': instance.includesParking,
    };

_ApiHotelResponseDto _$ApiHotelResponseDtoFromJson(Map<String, dynamic> json) =>
    _ApiHotelResponseDto(
      data: HotelDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApiHotelResponseDtoToJson(
  _ApiHotelResponseDto instance,
) => <String, dynamic>{'data': instance.data};

_SpotDto _$SpotDtoFromJson(Map<String, dynamic> json) => _SpotDto(
  id: json['id'] as String,
  tripId: json['tripId'] as String,
  userId: json['userId'] as String,
  cardType: json['cardType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  isDeleted: json['isDeleted'] as bool,
  spotName: json['spotName'] as String?,
  address: json['address'] as String?,
  category: json['category'] as String?,
  notes: json['notes'] as String?,
  hasVisited: json['hasVisited'] as bool?,
);

Map<String, dynamic> _$SpotDtoToJson(_SpotDto instance) => <String, dynamic>{
  'id': instance.id,
  'tripId': instance.tripId,
  'userId': instance.userId,
  'cardType': instance.cardType,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'schemaVersion': instance.schemaVersion,
  'isDeleted': instance.isDeleted,
  'spotName': instance.spotName,
  'address': instance.address,
  'category': instance.category,
  'notes': instance.notes,
  'hasVisited': instance.hasVisited,
};

_PaginatedSpotDto _$PaginatedSpotDtoFromJson(Map<String, dynamic> json) =>
    _PaginatedSpotDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => SpotDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$PaginatedSpotDtoToJson(_PaginatedSpotDto instance) =>
    <String, dynamic>{'data': instance.data, 'count': instance.count};

_SpotCreateDto _$SpotCreateDtoFromJson(Map<String, dynamic> json) =>
    _SpotCreateDto(
      spotName: json['spotName'] as String?,
      address: json['address'] as String?,
      category: json['category'] as String?,
      notes: json['notes'] as String?,
      hasVisited: json['hasVisited'] as bool?,
    );

Map<String, dynamic> _$SpotCreateDtoToJson(_SpotCreateDto instance) =>
    <String, dynamic>{
      'spotName': instance.spotName,
      'address': instance.address,
      'category': instance.category,
      'notes': instance.notes,
      'hasVisited': instance.hasVisited,
    };

_SpotUpdateDto _$SpotUpdateDtoFromJson(Map<String, dynamic> json) =>
    _SpotUpdateDto(
      spotName: json['spotName'] as String?,
      address: json['address'] as String?,
      category: json['category'] as String?,
      notes: json['notes'] as String?,
      hasVisited: json['hasVisited'] as bool?,
    );

Map<String, dynamic> _$SpotUpdateDtoToJson(_SpotUpdateDto instance) =>
    <String, dynamic>{
      'spotName': instance.spotName,
      'address': instance.address,
      'category': instance.category,
      'notes': instance.notes,
      'hasVisited': instance.hasVisited,
    };

_ApiSpotResponseDto _$ApiSpotResponseDtoFromJson(Map<String, dynamic> json) =>
    _ApiSpotResponseDto(
      data: SpotDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ApiSpotResponseDtoToJson(_ApiSpotResponseDto instance) =>
    <String, dynamic>{'data': instance.data};
