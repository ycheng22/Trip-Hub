import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../domain/entities/trip.dart';
import '../../../core/widgets/save_or_explain.dart';
import '../../../domain/entities/card.dart';
import '../../../domain/entities/card_labels.dart';
import '../../demo/demo_banner.dart';
import '../providers/card_provider.dart';
import '../providers/card_controller.dart';
import '../../../core/providers/feature_flags_provider.dart';
import '../providers/trip_provider.dart';
import '../services/notification_calculator.dart';
import '../services/trip_summary.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'widgets/weather_card.dart';
import 'widgets/faa_status_strip.dart';
import 'widgets/route_map.dart';
import 'widgets/timeline_section.dart';
import '../services/timeline_builder.dart';
import '../services/trip_zones.dart';
import '../providers/minute_ticker_provider.dart';
import '../../../core/time/zoned_time.dart';
import '../../../core/time/time_triplet.dart';
import '../../../core/theme/semantic_colors.dart';
import 'widgets/next_up_banner.dart';
import 'widgets/reminders_section.dart';
import 'widgets/checklist_section.dart';
import 'widgets/return_day_parking_pin.dart';
import '../services/trip_day_rules.dart';
import 'widgets/place_actions.dart';
import 'cards/flight_form.dart';
import 'cards/hotel_form.dart';
import 'cards/car_rental_form.dart';
import 'cards/parking_form.dart';
import 'cards/spot_form.dart';

class TripDetailPage extends ConsumerWidget {
  final Trip trip;

  const TripDetailPage({super.key, required this.trip});

  void _showAddCardModal(BuildContext context, String tripId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final theme = Theme.of(ctx);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg, horizontal: AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add to Itinerary',
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(Icons.flight, color: theme.colorScheme.primary),
                  ),
                  title: const Text('Flight'),
                  subtitle: const Text('Add flight info or auto-scan ticket/boarding pass'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.chip),
                    ),
                    child: Text(
                      'AI Scan',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onTertiaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push('/trips/$tripId/form', extra: FlightFormPage(tripId: tripId));
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber.withValues(alpha: 0.2),
                    child: const Icon(Icons.hotel, color: Colors.orange),
                  ),
                  title: const Text('Hotel & Lodging'),
                  subtitle: const Text('Hotel, Airbnb, resort reservation & check-in'),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push('/trips/$tripId/form', extra: HotelFormPage(tripId: tripId));
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.withValues(alpha: 0.2),
                    child: const Icon(Icons.car_rental, color: Colors.blue),
                  ),
                  title: const Text('Car Rental'),
                  subtitle: const Text('Vehicle booking, pickup & return location'),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push('/trips/$tripId/form', extra: CarRentalFormPage(tripId: tripId));
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.purple.withValues(alpha: 0.2),
                    child: const Icon(Icons.local_parking, color: Colors.purple),
                  ),
                  title: const Text('Parking'),
                  subtitle: const Text('Airport/lot parking, spot number & shuttle info'),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push('/trips/$tripId/form', extra: ParkingFormPage(tripId: tripId));
                  },
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green.withValues(alpha: 0.2),
                    child: const Icon(Icons.place, color: Colors.green),
                  ),
                  title: const Text('Place / Spot'),
                  subtitle: const Text('Attractions, sightseeing, restaurants & notes'),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.push('/trips/$tripId/form', extra: SpotFormPage(tripId: tripId));
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openCardEdit(BuildContext context, String tripId, TripCard card) {
    if (card is FlightCard) {
      context.push('/trips/$tripId/form', extra: FlightFormPage(tripId: tripId, existingCard: card));
    } else if (card is HotelCard) {
      context.push('/trips/$tripId/form', extra: HotelFormPage(tripId: tripId, existingCard: card));
    } else if (card is CarRentalCard) {
      context.push('/trips/$tripId/form', extra: CarRentalFormPage(tripId: tripId, existingCard: card));
    } else if (card is ParkingCard) {
      context.push('/trips/$tripId/form', extra: ParkingFormPage(tripId: tripId, existingCard: card));
    } else if (card is SpotCard) {
      context.push('/trips/$tripId/form', extra: SpotFormPage(tripId: tripId, existingCard: card));
    }
  }

  Future<void> _confirmDeleteCard(BuildContext context, WidgetRef ref, String tripId, TripCard card) async {
    final theme = Theme.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item?'),
        content: const Text('Are you sure you want to remove this item from your itinerary?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      await saveOrExplain(
        context,
        () => ref.read(cardControllerProvider.notifier).deleteCard(tripId, card),
        fallback: 'Could not delete. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(tripsProvider);
    final currentTrip = tripsAsync.value?.where((t) => t.tripId == trip.tripId).firstOrNull ?? trip;

    final cardsAsync = ref.watch(tripCardsProvider(currentTrip.tripId));

    return Scaffold(
      appBar: AppBar(
        title: Text(currentTrip.name ?? 'Trip Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit Trip Details',
            onPressed: () {
              context.push('/trips/${currentTrip.tripId}/edit', extra: currentTrip);
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Share Trip',
            onPressed: () async {
              final cards = await ref.read(tripCardsProvider(currentTrip.tripId).future);
              final buffer = StringBuffer();
              buffer.writeln('Trip: ${currentTrip.name ?? 'My Trip'}');
              if (currentTrip.destination != null && currentTrip.destination!.isNotEmpty) {
                buffer.writeln('Destination: ${currentTrip.destination}');
              }
              if (currentTrip.departureTime?.utcInstant != null) {
                buffer.writeln('Departure: ${DateFormat('MMM dd, yyyy').format(currentTrip.departureTime!.utcInstant.toLocal())}');
              }
              if (currentTrip.arrivalTime?.utcInstant != null) {
                buffer.writeln('Return: ${DateFormat('MMM dd, yyyy').format(currentTrip.arrivalTime!.utcInstant.toLocal())}');
              }
              buffer.writeln('----------------------');

              if (cards.isNotEmpty) {
                final sortedCards = List<TripCard>.from(cards);
                sortedCards.sort((a, b) => a.createdAt.compareTo(b.createdAt));

                for (final card in sortedCards) {
                  if (card is FlightCard) {
                    buffer.writeln('✈️ Flight: ${card.airline ?? ''} ${card.flightNumber ?? ''} (${card.departureAirport ?? ''} -> ${card.arrivalAirport ?? ''})');
                  } else if (card is ParkingCard) {
                    buffer.writeln('🅿️ Parking: ${card.lotName ?? ''} @ ${card.address ?? ''}');
                  } else if (card is CarRentalCard) {
                    buffer.writeln('🚗 Rental: ${card.company ?? ''} @ ${card.pickupAddress ?? ''}');
                  } else if (card is HotelCard) {
                    buffer.writeln('🏨 Hotel: ${card.hotelName ?? ''} @ ${card.address ?? ''}');
                  } else if (card is SpotCard) {
                    buffer.writeln('📍 Spot: ${card.spotName ?? ''} (${spotCategoryLabels[card.category] ?? card.category ?? ''})');
                  }
                }
              } else {
                buffer.writeln('No items added yet.');
              }
              await Share.share(buffer.toString());
            },
          ),
        ],
      ),
      body: Column(children: [const DemoBanner(), Expanded(child: cardsAsync.when(
        data: (cards) {
          final zones = ref.watch(tripZonesProvider(currentTrip.tripId)).value;
          final pinParking = (zones != null &&
                  isReturnDay(zones.flights, zones, ref.watch(minuteTickerProvider).value ?? DateTime.now().toUtc()))
              ? cards.whereType<ParkingCard>().where((c) => !c.isDeleted).firstOrNull
              : null;

          final flightCount = cards.whereType<FlightCard>().length;
          final hotelCount = cards.whereType<HotelCard>().length;
          final rentalCount = cards.whereType<CarRentalCard>().length;
          final parkingCount = cards.whereType<ParkingCard>().length;
          final spotCount = cards.whereType<SpotCard>().length;

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              // Trip Overview Hero Card
              _buildTripHero(context, currentTrip, summarizeTrip(currentTrip, cards), flightCount, hotelCount, rentalCount, parkingCount, spotCount),
              NextUpBanner(
                tripId: currentTrip.tripId,
                cards: cards,
                onOpenCard: (id) {
                  final c = cards.where((c) => c.id == id).firstOrNull;
                  if (c != null) _openCardEdit(context, currentTrip.tripId, c);
                },
              ),
              if (pinParking != null) ReturnDayParkingPin(parking: pinParking),
              RemindersSection(
                tripId: currentTrip.tripId,
                cards: cards,
                onOpenCard: (id) {
                  final c = cards.where((c) => c.id == id).firstOrNull;
                  if (c != null) _openCardEdit(context, currentTrip.tripId, c);
                },
              ),
              ChecklistSection(trip: currentTrip),
              if (ref.watch(featureFlagsProvider).enableStaticMap && _flightLegs(cards).isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                RouteMap(legs: _flightLegs(cards)),
              ],
              const SizedBox(height: AppSpacing.xl),

              // Empty state or the timeline
              if (cards.where((c) => !c.isDeleted).isEmpty)
                _buildEmptyState(context, currentTrip.tripId)
              else if (zones == null)
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                TimelineSection(
                  model: buildTimeline(cards, zones, ref.watch(minuteTickerProvider).value ?? DateTime.now().toUtc()),
                  nowUtc: ref.watch(minuteTickerProvider).value ?? DateTime.now().toUtc(),
                  buildTile: (c) => _buildCardItem(context, ref, currentTrip.tripId, c),
                  onAddItem: () => _showAddCardModal(context, currentTrip.tripId),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ))]),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCardModal(context, currentTrip.tripId),
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
      ),
    );
  }

  Widget _buildTripHero(
    BuildContext context,
    Trip trip,
    TripSummary summary,
    int flightCount,
    int hotelCount,
    int rentalCount,
    int parkingCount,
    int spotCount,
  ) {
    final theme = Theme.of(context);
    final dateString = summary.dateRangeLabel ?? 'Dates not set';
    final hasDates = summary.startUtc != null || summary.endUtc != null;
    final isExpired = summary.isPast(DateTime.now().toUtc());

    return Card(
      elevation: 3,
      color: theme.colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: theme.colorScheme.primary,
                  child: Icon(Icons.card_travel, color: theme.colorScheme.onPrimary, size: 28),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trip.name ?? 'Unnamed Trip',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 18, color: theme.colorScheme.primary),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              summary.routeLabel ?? trip.destination ?? 'Unknown destination',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_month, size: 18, color: theme.colorScheme.primary),
                    const SizedBox(width: 6),
                    Text(
                      dateString,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                if (hasDates)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
                    decoration: BoxDecoration(
                      color: isExpired
                          ? theme.colorScheme.surfaceContainerHighest
                          : theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(AppRadius.chip),
                    ),
                    child: Text(
                      isExpired ? 'Past Trip' : 'Upcoming',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isExpired
                            ? theme.colorScheme.onSurfaceVariant
                            : theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            // Item counters strip
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _buildSummaryBadge(theme, Icons.flight, '$flightCount Flight${flightCount == 1 ? '' : 's'}'),
                _buildSummaryBadge(theme, Icons.hotel, '$hotelCount Hotel${hotelCount == 1 ? '' : 's'}'),
                _buildSummaryBadge(theme, Icons.car_rental, '$rentalCount Rental${rentalCount == 1 ? '' : 's'}'),
                _buildSummaryBadge(theme, Icons.local_parking, '$parkingCount Parking'),
                _buildSummaryBadge(theme, Icons.place, '$spotCount Spot${spotCount == 1 ? '' : 's'}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryBadge(ThemeData theme, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.primary),
          const SizedBox(width: 4),
          Text(label, style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String tripId) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Icon(Icons.travel_explore, size: 64, color: theme.colorScheme.primary),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No items in your itinerary yet',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Add flights, hotels, car rentals, parking, and places you want to visit to organize your trip:',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            _buildQuickAddTile(
              context,
              icon: Icons.flight,
              title: 'Add Flight',
              subtitle: 'Scan ticket or enter airline and airport details',
              badge: 'AI Scan',
              color: theme.colorScheme.primary,
              onTap: () => context.push('/trips/$tripId/form', extra: FlightFormPage(tripId: tripId)),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildQuickAddTile(
              context,
              icon: Icons.hotel,
              title: 'Add Hotel & Stay',
              subtitle: 'Check-in dates, address & booking confirmation',
              color: Colors.orange,
              onTap: () => context.push('/trips/$tripId/form', extra: HotelFormPage(tripId: tripId)),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildQuickAddTile(
              context,
              icon: Icons.car_rental,
              title: 'Add Car Rental',
              subtitle: 'Rental agency, pickup location & times',
              color: Colors.blue,
              onTap: () => context.push('/trips/$tripId/form', extra: CarRentalFormPage(tripId: tripId)),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildQuickAddTile(
              context,
              icon: Icons.local_parking,
              title: 'Add Parking',
              subtitle: 'Airport parking, spot numbers & shuttle info',
              color: Colors.purple,
              onTap: () => context.push('/trips/$tripId/form', extra: ParkingFormPage(tripId: tripId)),
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildQuickAddTile(
              context,
              icon: Icons.place,
              title: 'Add Spot / Attraction',
              subtitle: 'Places to visit, sightseeing & activities',
              color: Colors.green,
              onTap: () => context.push('/trips/$tripId/form', extra: SpotFormPage(tripId: tripId)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    String? badge,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.button),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                      if (badge != null) ...[
                        const SizedBox(width: AppSpacing.xs),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.tertiaryContainer,
                            borderRadius: BorderRadius.circular(AppRadius.chip),
                          ),
                          child: Text(
                            badge,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onTertiaryContainer,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _buildCardItem(BuildContext context, WidgetRef ref, String tripId, TripCard card) {
    final theme = Theme.of(context);
    final zones = ref.watch(tripZonesProvider(tripId)).value;

    if (card is FlightCard) {
      final depZone = zones?.zoneForFlightTime(card, arrival: false) ?? card.scheduledDeparture?.ianaTimeZone ?? 'UTC';
      final timeStr = card.scheduledDeparture != null ? formatZoned(card.scheduledDeparture!.utcInstant, depZone) : null;
      final isUnconfirmed = card.scheduledDeparture != null && !card.scheduledDeparture!.confirmedByUser;
      final hasCheckedBag = card.hasCheckedBag == true;
      final bagDropTime = NotificationCalculator.calculateBaggageDrop(card);
      final bagDropTimeStr = bagDropTime != null ? formatZoned(bagDropTime, depZone, pattern: 'h:mm a') : null;

      return Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () => _openCardEdit(context, tripId, card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(Icons.flight, color: theme.colorScheme.primary),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    '${card.airline ?? 'Flight'} ${card.flightNumber ?? ''}'.trim(),
                                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (card.direction != null && card.direction!.isNotEmpty) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: card.direction == 'RETURN'
                                          ? Colors.purple.withValues(alpha: 0.15)
                                          : Colors.blue.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(AppRadius.chip),
                                    ),
                                    child: Text(
                                      card.direction == 'RETURN' ? 'Return' : 'Outbound',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: card.direction == 'RETURN' ? Colors.purple : Colors.blue,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          _buildCardMenu(context, ref, tripId, card),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            card.departureAirport ?? '---',
                            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                            child: Icon(Icons.arrow_forward, size: 16),
                          ),
                          Text(
                            card.arrivalAirport ?? '---',
                            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      if (timeStr != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.schedule, size: 14, color: isUnconfirmed ? theme.colorScheme.tertiary : theme.colorScheme.onSurfaceVariant),
                            const SizedBox(width: 4),
                            Text(
                              timeStr,
                              style: theme.textTheme.bodySmall?.copyWith(color: isUnconfirmed ? theme.colorScheme.tertiary : theme.colorScheme.onSurfaceVariant),
                            ),
                            if (isUnconfirmed) ...[
                              const SizedBox(width: 4),
                              Text('(Unconfirmed)', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.tertiary, fontStyle: FontStyle.italic)),
                            ]
                          ],
                        ),
                      ],
                      if (card.confirmationCode != null && card.confirmationCode!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(AppRadius.chip),
                          ),
                          child: Text(
                            'Ref: ${card.confirmationCode}',
                            style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      if (hasCheckedBag && bagDropTimeStr != null) ...[
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(AppRadius.chip),
                          ),
                          child: Text(
                            'Bag Drop Deadline: $bagDropTimeStr',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.error,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                      ..._buildFlightLiveInfo(ref, card),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (card is HotelCard) {
      final checkInStr = card.checkInTime != null
          ? formatZoned(card.checkInTime!.utcInstant, zones?.zoneForCard(card) ?? card.checkInTime!.ianaTimeZone)
          : null;

      return Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () => _openCardEdit(context, tripId, card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.orange.withValues(alpha: 0.15),
                  child: const Icon(Icons.hotel, color: Colors.orange),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              card.hotelName ?? 'Hotel Reservation',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          _buildCardMenu(context, ref, tripId, card),
                        ],
                      ),
                      if (card.address != null && card.address!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          card.address!,
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                      if (checkInStr != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Check-in: $checkInStr',
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ],
                      if (card.confirmationCode != null && card.confirmationCode!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(AppRadius.chip),
                          ),
                          child: Text(
                            'Ref: ${card.confirmationCode}',
                            style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                      _zonedTimeRow(theme, 'Check-out', card.checkOutTime, zones?.zoneForCard(card)),
                      PlaceActions(address: card.address ?? card.hotelName, phone: card.phone),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (card is CarRentalCard) {
      return Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () => _openCardEdit(context, tripId, card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue.withValues(alpha: 0.15),
                  child: const Icon(Icons.car_rental, color: Colors.blue),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              card.company ?? 'Car Rental',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          _buildCardMenu(context, ref, tripId, card),
                        ],
                      ),
                      if (card.pickupAddress != null && card.pickupAddress!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Pickup: ${card.pickupAddress}',
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                      if (card.carType != null && card.carType!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Vehicle: ${card.carType}',
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ],
                      _zonedTimeRow(theme, 'Pickup', card.pickupTime, zones?.zoneForCard(card)),
                      _zonedTimeRow(theme, 'Return', card.returnTime, zones?.zoneForCard(card)),
                      PlaceActions(address: card.pickupAddress, phone: card.phone),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (card is ParkingCard) {
      return Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () => _openCardEdit(context, tripId, card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.purple.withValues(alpha: 0.15),
                  child: const Icon(Icons.local_parking, color: Colors.purple),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              card.lotName ?? 'Parking Reservation',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          _buildCardMenu(context, ref, tripId, card),
                        ],
                      ),
                      if (card.address != null && card.address!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          card.address!,
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                      if (card.spotNumber != null && card.spotNumber!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Spot: ${card.spotNumber}',
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ],
                      _zonedTimeRow(theme, 'Entry', card.entryTime, zones?.zoneForCard(card)),
                      _zonedTimeRow(theme, 'Exit', card.exitTime, zones?.zoneForCard(card)),
                      PlaceActions(address: card.address ?? card.lotName, phone: card.shuttlePhone),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (card is SpotCard) {
      return Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.card),
          onTap: () => _openCardEdit(context, tripId, card),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.green.withValues(alpha: 0.15),
                  child: const Icon(Icons.place, color: Colors.green),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              card.spotName ?? 'Spot / Attraction',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          _buildCardMenu(context, ref, tripId, card),
                        ],
                      ),
                      if (card.category != null && card.category!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          spotCategoryLabels[card.category] ?? card.category!,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary),
                        ),
                      ],
                      if (card.notes != null && card.notes!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          card.notes!,
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                      PlaceActions(address: card.address),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  /// Live weather (within 7 days, not departed) and FAA status (departure day ±1, airport local time).
  List<Widget> _buildFlightLiveInfo(WidgetRef ref, FlightCard card) {
    final flags = ref.watch(featureFlagsProvider);
    final now = DateTime.now().toUtc();
    final horizon = now.add(const Duration(days: 7));
    final widgets = <Widget>[];

    bool inWeatherWindow(DateTime t) => t.isAfter(now) && !t.isAfter(horizon);

    if (flags.enableWeatherCard) {
      final dep = card.scheduledDeparture?.utcInstant.toUtc();
      final depCode = card.departureAirport?.trim();
      if (dep != null && depCode != null && depCode.isNotEmpty && inWeatherWindow(dep)) {
        widgets.add(WeatherStrip(iata: depCode.toUpperCase(), atUtc: dep, label: depCode.toUpperCase()));
      }
      final arr = card.scheduledArrival?.utcInstant.toUtc();
      final arrCode = card.arrivalAirport?.trim();
      if (arr != null && arrCode != null && arrCode.isNotEmpty && inWeatherWindow(arr)) {
        widgets.add(WeatherStrip(iata: arrCode.toUpperCase(), atUtc: arr, label: arrCode.toUpperCase()));
      }
    }

    final depCode = card.departureAirport?.trim();
    final dep = card.scheduledDeparture;
    if (flags.enableFaaStatus && dep != null && depCode != null && depCode.isNotEmpty &&
        _isWithinOneDayLocal(dep.utcInstant, dep.ianaTimeZone)) {
      widgets.add(FaaStatusStrip(iata: depCode.toUpperCase()));
    }

    if (widgets.isEmpty) return const [];
    return [const SizedBox(height: AppSpacing.sm), const Divider(height: 1), ...widgets];
  }

  static bool _tzReady = false;

  /// True when [instant]'s calendar date in [ianaZone] is yesterday, today or tomorrow in that zone.
  static bool _isWithinOneDayLocal(DateTime instant, String ianaZone) {
    if (!_tzReady) {
      tzdata.initializeTimeZones();
      _tzReady = true;
    }
    tz.Location loc;
    try {
      loc = tz.getLocation(ianaZone);
    } catch (_) {
      return false;
    }
    final flightLocal = tz.TZDateTime.from(instant, loc);
    final nowLocal = tz.TZDateTime.now(loc);
    final flightDay = DateTime.utc(flightLocal.year, flightLocal.month, flightLocal.day);
    final today = DateTime.utc(nowLocal.year, nowLocal.month, nowLocal.day);
    return flightDay.difference(today).inDays.abs() <= 1;
  }

  /// (from, to) IATA pairs for every flight with both airports, in departure order.
  static List<(String, String)> _flightLegs(List<TripCard> cards) {
    final flights = cards.whereType<FlightCard>().where((f) =>
        (f.departureAirport?.trim().isNotEmpty ?? false) && (f.arrivalAirport?.trim().isNotEmpty ?? false)).toList()
      ..sort((a, b) => (a.scheduledDeparture?.utcInstant ?? a.createdAt)
          .compareTo(b.scheduledDeparture?.utcInstant ?? b.createdAt));
    return [
      for (final f in flights) (f.departureAirport!.trim().toUpperCase(), f.arrivalAirport!.trim().toUpperCase())
    ];
  }

  /// "Pickup: Nov 26, 10:00 AM EST" in the card's zone; empty when there is no time.
  Widget _zonedTimeRow(ThemeData theme, String label, TimeTriplet? t, String? zone) {
    if (t == null) return const SizedBox.shrink();
    final semantic = theme.extension<SemanticColors>()!;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text.rich(TextSpan(
        style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: '$label: ${formatZoned(t.utcInstant, zone ?? t.ianaTimeZone)}'),
          if (!t.confirmedByUser)
            TextSpan(text: '  unconfirmed', style: TextStyle(color: semantic.timeUnconfirmed, fontStyle: FontStyle.italic)),
        ],
      )),
    );
  }

  Widget _buildCardMenu(BuildContext context, WidgetRef ref, String tripId, TripCard card) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, size: 20),
      onSelected: (val) {
        if (val == 'edit') {
          _openCardEdit(context, tripId, card);
        } else if (val == 'delete') {
          _confirmDeleteCard(context, ref, tripId, card);
        }
      },
      itemBuilder: (ctx) => [
        const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit, size: 18), SizedBox(width: 8), Text('Edit')])),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, size: 18, color: Theme.of(ctx).colorScheme.error),
              const SizedBox(width: 8),
              Text('Delete', style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
            ],
          ),
        ),
      ],
    );
  }
}
