import 'package:flutter/widgets.dart';

import '../../domain/entities/card.dart';
import 'app_colors.dart';
import 'app_icons.dart';

/// The five kinds of itinerary items with their icon and colors.
enum ItemKind {
  flight(AppIcons.plane, AppColors.flight, AppColors.flightTint),
  hotel(AppIcons.bed, AppColors.hotel, AppColors.hotelTint),
  car(AppIcons.car, AppColors.car, AppColors.carTint),
  parking(AppIcons.squareParking, AppColors.parking, AppColors.parkingTint),
  place(AppIcons.mapPin, AppColors.place, AppColors.placeTint);

  const ItemKind(this.icon, this.color, this.tint);

  final IconData icon;
  final Color color;
  final Color tint;

  static ItemKind of(TripCard card) => switch (card) {
        FlightCard() => flight,
        HotelCard() => hotel,
        CarRentalCard() => car,
        ParkingCard() => parking,
        _ => place,
      };
}
