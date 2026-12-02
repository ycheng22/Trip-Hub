import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/item_kind.dart';
import '../../../core/widgets/dusk_sky.dart';
import '../../../core/widgets/elements.dart';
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

  /// Opens the empty form of one item type.
  void _openNewForm(BuildContext context, String tripId, ItemKind kind) {
    context.push(
      '/trips/$tripId/form',
      extra: switch (kind) {
        ItemKind.flight => FlightFormPage(tripId: tripId),
        ItemKind.hotel => HotelFormPage(tripId: tripId),
        ItemKind.car => CarRentalFormPage(tripId: tripId),
        ItemKind.parking => ParkingFormPage(tripId: tripId),
        ItemKind.place => SpotFormPage(tripId: tripId),
      },
    );
  }

  void _showAddCardModal(BuildContext context, String tripId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final theme = Theme.of(ctx);
        Widget option(ItemKind kind, String title, String subtitle, {Widget? trailing}) => ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 6),
              horizontalTitleGap: 14,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button)),
              leading: ItemIcon(kind, size: 44),
              title: Text(title),
              subtitle: Text(subtitle),
              trailing: trailing,
              onTap: () {
                Navigator.pop(ctx);
                _openNewForm(context, tripId, kind);
              },
            );

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg, horizontal: AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Add to itinerary', style: theme.textTheme.titleLarge),
                      IconButton(
                        icon: Icon(AppIcons.x, color: theme.colorScheme.onSurfaceVariant),
                        tooltip: 'Close',
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                option(ItemKind.flight, 'Flight', 'Add flight info or auto-scan ticket/boarding pass',
                    trailing: const AiScanTag()),
                option(ItemKind.hotel, 'Hotel & lodging', 'Hotel, Airbnb, resort reservation & check-in'),
                option(ItemKind.car, 'Car rental', 'Vehicle booking, pickup & return location'),
                option(ItemKind.parking, 'Parking', 'Airport/lot parking, spot number & shuttle info'),
                option(ItemKind.place, 'Place / spot', 'Attractions, sightseeing, restaurants & notes'),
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
        title: const Text('Delete item?'),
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
        title: Text(currentTrip.name ?? 'Trip details'),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.penLine),
            tooltip: 'Edit trip details',
            onPressed: () {
              context.push('/trips/${currentTrip.tripId}/edit', extra: currentTrip);
            },
          ),
          IconButton(
            icon: const Icon(AppIcons.share),
            tooltip: 'Share trip',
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
            // The bottom space keeps the last card clear of the Add button.
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 88),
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
        icon: const Icon(AppIcons.plus),
        label: const Text('Add item'),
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
    final scheme = theme.colorScheme;
    final dateString = summary.dateRangeLabel ?? 'Dates not set';
    final hasDates = summary.startUtc != null || summary.endUtc != null;
    final isExpired = summary.isPast(DateTime.now().toUtc());
    final width = MediaQuery.sizeOf(context).width - 2 * AppSpacing.lg;
    final wide = width > 440;
    final name = trip.name ?? 'Unnamed trip';
    final route = summary.routeLabel ?? trip.destination ?? 'Unknown destination';
    final nameStyle = theme.textTheme.headlineSmall?.copyWith(color: scheme.onPrimary);
    final routeStyle = theme.textTheme.titleSmall?.copyWith(color: scheme.onPrimary);

    // Long names and routes run across the airplane: fade it so the text stays readable.
    (double, int) measure(String text, TextStyle? style) {
      final p = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout(maxWidth: width - 92);
      final lines = p.computeLineMetrics();
      final result = (p.width, lines.length);
      p.dispose();
      return result;
    }

    final (nameWidth, nameLines) = measure(name, nameStyle);
    final (routeWidth, routeLines) = measure(route, routeStyle);
    final planeLeft = DuskSky.heroPlaneLeft(width);
    final crossesPlane = nameLines > 2 ||
        routeLines > 1 ||
        100 + routeWidth > planeLeft ||
        (wide && 76 + nameWidth > planeLeft + 60);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: DuskSky(
        scene: SkyScene.hero,
        planeOpacity: crossesPlane ? 0.25 : 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: wide ? 188 : 236),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(color: scheme.surface, shape: BoxShape.circle),
                      child: Icon(AppIcons.briefcase, color: scheme.primary, size: 24),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: nameStyle),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(AppIcons.mapPin, size: 18, color: AppColors.skyPeach),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(route, style: routeStyle),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(AppIcons.calendar, size: 18, color: scheme.onPrimary),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              dateString,
                              style: theme.textTheme.bodyLarge
                                  ?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.w600),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          if (hasDates)
                            TagPill(
                              isExpired ? 'Past trip' : 'Upcoming',
                              color: isExpired ? scheme.onSurfaceVariant : scheme.onPrimary,
                              background: isExpired ? scheme.surfaceContainerHighest : scheme.primary,
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      // Item counters strip
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _buildSummaryBadge(theme, ItemKind.flight, '$flightCount Flight${flightCount == 1 ? '' : 's'}'),
                          _buildSummaryBadge(theme, ItemKind.hotel, '$hotelCount Hotel${hotelCount == 1 ? '' : 's'}'),
                          _buildSummaryBadge(theme, ItemKind.car, '$rentalCount Rental${rentalCount == 1 ? '' : 's'}'),
                          _buildSummaryBadge(theme, ItemKind.parking, '$parkingCount Parking'),
                          _buildSummaryBadge(theme, ItemKind.place, '$spotCount Spot${spotCount == 1 ? '' : 's'}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryBadge(ThemeData theme, ItemKind kind, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(13)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(kind.icon, size: 15, color: theme.colorScheme.secondary),
          const SizedBox(width: 5),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String tripId) {
    final theme = Theme.of(context);
    Widget add(ItemKind kind, String title, String subtitle, {bool aiScan = false}) => _buildQuickAddTile(
          context,
          kind: kind,
          title: title,
          subtitle: subtitle,
          aiScan: aiScan,
          onTap: () => _openNewForm(context, tripId, kind),
        );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Icon(AppIcons.globe, size: 56, color: theme.colorScheme.secondary),
            const SizedBox(height: AppSpacing.md),
            Text('No items in your itinerary yet', style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Add flights, hotels, car rentals, parking, and places you want to visit to organize your trip:',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            add(ItemKind.flight, 'Add flight', 'Scan ticket or enter airline and airport details', aiScan: true),
            const SizedBox(height: AppSpacing.sm),
            add(ItemKind.hotel, 'Add hotel & stay', 'Check-in dates, address & booking confirmation'),
            const SizedBox(height: AppSpacing.sm),
            add(ItemKind.car, 'Add car rental', 'Rental agency, pickup location & times'),
            const SizedBox(height: AppSpacing.sm),
            add(ItemKind.parking, 'Add parking', 'Airport parking, spot numbers & shuttle info'),
            const SizedBox(height: AppSpacing.sm),
            add(ItemKind.place, 'Add spot / attraction', 'Places to visit, sightseeing & activities'),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddTile(
    BuildContext context, {
    required ItemKind kind,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool aiScan,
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
            ItemIcon(kind),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(title, style: theme.textTheme.titleSmall),
                      if (aiScan) const AiScanTag(),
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
            Icon(AppIcons.chevronRight, size: 20, color: theme.colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  /// The shared look of every itinerary card: round icon, title with the menu, details below.
  Widget _buildTile(
    BuildContext context,
    WidgetRef ref,
    String tripId,
    TripCard card, {
    required String title,
    Widget? tag,
    required List<Widget> details,
  }) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: () => _openCardEdit(context, tripId, card),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ItemIcon(ItemKind.of(card)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 36),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 2,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [Text(title, style: theme.textTheme.titleSmall), ?tag],
                          ),
                        ),
                        for (final d in details) Padding(padding: const EdgeInsets.only(top: 4), child: d),
                      ],
                    ),
                    Positioned(top: 0, right: 0, child: _buildCardMenu(context, ref, tripId, card)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardItem(BuildContext context, WidgetRef ref, String tripId, TripCard card) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final semantic = theme.extension<SemanticColors>()!;
    final zones = ref.watch(tripZonesProvider(tripId)).value;

    Widget muted(String text) =>
        Text(text, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant));
    Widget refTag(String code) =>
        TagPill('Ref: $code', color: scheme.onSurface, background: scheme.surfaceContainerHighest, square: true);
    bool has(String? v) => v != null && v.isNotEmpty;
    Widget tile({required String title, Widget? tag, required List<Widget> details}) =>
        _buildTile(context, ref, tripId, card, title: title, tag: tag, details: details);

    if (card is FlightCard) {
      final depZone = zones?.zoneForFlightTime(card, arrival: false) ?? card.scheduledDeparture?.ianaTimeZone ?? 'UTC';
      final timeStr = card.scheduledDeparture != null ? formatZoned(card.scheduledDeparture!.utcInstant, depZone) : null;
      final isUnconfirmed = card.scheduledDeparture != null && !card.scheduledDeparture!.confirmedByUser;
      final hasCheckedBag = card.hasCheckedBag == true;
      final bagDropTime = NotificationCalculator.calculateBaggageDrop(card);
      final bagDropTimeStr = bagDropTime != null ? formatZoned(bagDropTime, depZone, pattern: 'h:mm a') : null;
      final timeColor = isUnconfirmed ? semantic.timeUnconfirmed : scheme.onSurface;
      final route = theme.textTheme.titleMedium?.copyWith(fontSize: 18, height: 24 / 18);
      final live = _buildFlightLiveInfo(ref, card);

      return tile(
        title: '${card.airline ?? 'Flight'} ${card.flightNumber ?? ''}'.trim(),
        tag: has(card.direction)
            ? TagPill(
                card.direction == 'RETURN' ? 'Return' : 'Outbound',
                color: scheme.onPrimaryContainer,
                background: scheme.primaryContainer,
              )
            : null,
        details: [
          Row(
            children: [
              Text(card.departureAirport ?? '---', style: route),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: Icon(AppIcons.arrowRight, size: 18),
              ),
              Text(card.arrivalAirport ?? '---', style: route),
            ],
          ),
          if (timeStr != null)
            Row(
              children: [
                Icon(
                  AppIcons.clock,
                  size: 15,
                  color: isUnconfirmed ? semantic.timeUnconfirmed : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    isUnconfirmed ? '$timeStr (unconfirmed)' : timeStr,
                    style: theme.textTheme.bodySmall?.copyWith(color: timeColor, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          if (has(card.confirmationCode) || (hasCheckedBag && bagDropTimeStr != null))
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (has(card.confirmationCode)) refTag(card.confirmationCode!),
                if (hasCheckedBag && bagDropTimeStr != null)
                  TagPill(
                    'Bag drop deadline: $bagDropTimeStr',
                    color: semantic.deadlineCriticalHighlight,
                    background: semantic.deadlineCriticalBase,
                    square: true,
                  ),
              ],
            ),
          ...live,
        ],
      );
    } else if (card is HotelCard) {
      return tile(
        title: card.hotelName ?? 'Hotel reservation',
        details: [
          if (has(card.address)) muted(card.address!),
          if (card.checkInTime != null) _zonedTimeRow(theme, 'Check-in', card.checkInTime!, zones?.zoneForCard(card)),
          if (has(card.confirmationCode)) refTag(card.confirmationCode!),
          if (card.checkOutTime != null)
            _zonedTimeRow(theme, 'Check-out', card.checkOutTime!, zones?.zoneForCard(card)),
          PlaceActions(address: card.address ?? card.hotelName, phone: card.phone),
        ],
      );
    } else if (card is CarRentalCard) {
      return tile(
        title: card.company ?? 'Car rental',
        details: [
          if (has(card.pickupAddress)) muted('Pickup: ${card.pickupAddress}'),
          if (has(card.carType)) _valueRow(theme, 'Vehicle', card.carType!),
          if (card.pickupTime != null) _zonedTimeRow(theme, 'Pickup', card.pickupTime!, zones?.zoneForCard(card)),
          if (card.returnTime != null) _zonedTimeRow(theme, 'Return', card.returnTime!, zones?.zoneForCard(card)),
          PlaceActions(address: card.pickupAddress, phone: card.phone),
        ],
      );
    } else if (card is ParkingCard) {
      return tile(
        title: card.lotName ?? 'Parking reservation',
        details: [
          if (has(card.address)) muted(card.address!),
          if (has(card.spotNumber)) _valueRow(theme, 'Spot', card.spotNumber!),
          if (card.entryTime != null) _zonedTimeRow(theme, 'Entry', card.entryTime!, zones?.zoneForCard(card)),
          if (card.exitTime != null) _zonedTimeRow(theme, 'Exit', card.exitTime!, zones?.zoneForCard(card)),
          PlaceActions(address: card.address ?? card.lotName, phone: card.shuttlePhone),
        ],
      );
    } else if (card is SpotCard) {
      return tile(
        title: card.spotName ?? 'Spot / attraction',
        details: [
          if (has(card.category))
            Text(
              spotCategoryLabels[card.category] ?? card.category!,
              style: theme.textTheme.bodySmall?.copyWith(color: scheme.secondary, fontWeight: FontWeight.w600),
            ),
          if (has(card.notes)) muted(card.notes!),
          PlaceActions(address: card.address),
        ],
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
    return [const Padding(padding: EdgeInsets.only(top: 4, bottom: 2), child: Divider(height: 1)), ...widgets];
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

  /// "Pickup  Nov 26, 10:00 AM EST" in the card's zone.
  Widget _zonedTimeRow(ThemeData theme, String label, TimeTriplet t, String? zone) =>
      _valueRow(theme, label, formatZoned(t.utcInstant, zone ?? t.ianaTimeZone), unconfirmed: !t.confirmedByUser);

  Widget _valueRow(ThemeData theme, String label, String value, {bool unconfirmed = false}) {
    final semantic = theme.extension<SemanticColors>()!;
    return Text.rich(TextSpan(
      style: theme.textTheme.bodySmall,
      children: [
        TextSpan(text: '$label ', style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
        TextSpan(text: value, style: const TextStyle(fontWeight: FontWeight.w600)),
        if (unconfirmed)
          TextSpan(text: '  unconfirmed', style: TextStyle(color: semantic.timeUnconfirmed, fontWeight: FontWeight.w600)),
      ],
    ));
  }

  Widget _buildCardMenu(BuildContext context, WidgetRef ref, String tripId, TripCard card) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 36,
      height: 28,
      child: PopupMenuButton<String>(
        padding: EdgeInsets.zero,
        icon: Icon(AppIcons.ellipsisVertical, size: 20, color: scheme.onSurfaceVariant),
        onSelected: (val) {
          if (val == 'edit') {
            _openCardEdit(context, tripId, card);
          } else if (val == 'delete') {
            _confirmDeleteCard(context, ref, tripId, card);
          }
        },
        itemBuilder: (ctx) => [
          const PopupMenuItem(
            value: 'edit',
            child: Row(children: [Icon(AppIcons.penLine, size: 18), SizedBox(width: 10), Text('Edit')]),
          ),
          PopupMenuItem(
            value: 'delete',
            child: Row(
              children: [
                Icon(AppIcons.trash2, size: 18, color: scheme.error),
                const SizedBox(width: 10),
                Text('Delete', style: TextStyle(color: scheme.error)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
