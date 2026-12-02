import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/dusk_sky.dart';
import '../../../core/widgets/elements.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/trip_provider.dart';
import '../providers/card_provider.dart';
import '../services/trip_summary.dart';
import '../../../domain/entities/trip.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/api_error.dart';
import '../../../core/widgets/save_or_explain.dart';
import '../../demo/demo_banner.dart';
import '../../demo/demo_provider.dart';
import '../../demo/server_wake_notice.dart';

class TripListPage extends ConsumerWidget {
  const TripListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(tripsProvider);
    final theme = Theme.of(context);
    final isDemo = ref.watch(isDemoProvider);

    // After "Try demo": go straight to the sample trip, once.
    ref.listen(tripsProvider, (_, next) {
      final trips = next.value;
      if (trips == null || trips.isEmpty || !ref.read(demoAutoOpenProvider) || !ref.read(isDemoProvider)) return;
      ref.read(demoAutoOpenProvider.notifier).set(false);
      context.push('/trips/${trips.first.tripId}', extra: trips.first);
    });

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.lg,
        title: Text('My trips', style: theme.textTheme.titleLarge),
        actions: [
          IconButton(
            icon: const Icon(AppIcons.slidersHorizontal),
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
          ),
          IconButton(
            icon: const Icon(AppIcons.logOut),
            tooltip: 'Log out',
            onPressed: () async {
              if (isDemo && !await confirmLeaveDemo(context, title: 'Leave the demo?', action: 'Leave')) return;
              ref.read(authControllerProvider.notifier).signOut();
            },
          ),
        ],
      ),
      body: Column(children: [const DemoBanner(), Expanded(child: tripsAsync.when(
        data: (trips) {
          if (trips.isEmpty) {
            return const Center(child: Text('No trips yet. Create one!'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: trips.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              final trip = trips[index];
              final isExpired = trip.departureTime?.utcInstant != null &&
                  trip.departureTime!.utcInstant.isBefore(DateTime.now().toUtc());

              // Upcoming trips sit on the dusk sky, past ones on a plain card.
              final titleColor = isExpired ? theme.colorScheme.onSurfaceVariant : Colors.white;
              final textColor = isExpired ? theme.colorScheme.onSurfaceVariant : AppColors.skyInk;

              return Card(
                // cardTheme sets margin to bottom: md, but we use ListView.separated here, 
                // so let's clear card margin to avoid double spacing.
                margin: EdgeInsets.zero,
                shape: isExpired
                    ? null
                    : RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                child: _SkyIf(
                  !isExpired,
                  child: InkWell(
                    onTap: () => context.push('/trips/${trip.tripId}', extra: trip),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 116),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 14, AppSpacing.xs, 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    trip.name ?? 'Unnamed Trip',
                                    style: theme.textTheme.titleMedium?.copyWith(color: titleColor),
                                  ),
                                  const SizedBox(height: 6),
                                  _TripSubtitle(trip: trip, color: textColor, strong: titleColor),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(AppIcons.trash2, size: 20, color: isExpired ? theme.colorScheme.error : Colors.white),
                              tooltip: 'Delete trip',
                              onPressed: () {
                                saveOrExplain(
                                  context,
                                  () => ref.read(tripControllerProvider.notifier).deleteTrip(trip.tripId),
                                  fallback: 'Could not delete. Please try again.',
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [CircularProgressIndicator(), SizedBox(height: AppSpacing.md), ServerWakeNotice()],
          ),
        ),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(AppIcons.cloudOff, size: 40, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(height: AppSpacing.sm),
                Text(apiErrorMessage(error, fallback: 'Could not load your trips.'), textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.md),
                FilledButton(
                  onPressed: () {
                    ref.invalidate(demoSeedProvider);
                    ref.invalidate(tripsProvider);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ))]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/trips/new');
        },
        shape: const CircleBorder(),
        tooltip: 'New trip',
        child: const Icon(AppIcons.plus),
      ),
    );
  }
}

class _SkyIf extends StatelessWidget {
  final bool sky;
  final Widget child;

  const _SkyIf(this.sky, {required this.child});

  @override
  Widget build(BuildContext context) => sky
      ? DuskSky(scene: SkyScene.card, child: Material(type: MaterialType.transparency, child: child))
      : child;
}

/// "CLT → LGA · Sep 4 – Sep 9, 2026 · in 12 days", derived from the trip's cached cards.
class _TripSubtitle extends ConsumerWidget {
  final Trip trip;
  final Color color;
  final Color strong;

  const _TripSubtitle({required this.trip, required this.color, required this.strong});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final cards = ref.watch(tripCardsProvider(trip.tripId)).value;
    if (cards == null) {
      return Text(trip.destination ?? 'Unknown destination',
          style: theme.textTheme.bodyLarge?.copyWith(color: color));
    }
    final summary = summarizeTrip(trip, cards);
    final status = summary.statusLabel(DateTime.now().toUtc());
    final route = summary.routeLabel, dates = summary.dateRangeLabel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(children: [
            if (route != null)
              TextSpan(text: route, style: TextStyle(fontWeight: FontWeight.w700, color: strong)),
            if (route != null && dates != null) const TextSpan(text: '   '),
            if (dates != null) TextSpan(text: dates),
            if (route == null && dates == null) const TextSpan(text: 'No dates yet'),
          ]),
          style: theme.textTheme.bodyLarge?.copyWith(color: color),
        ),
        // Without a tag, keep the last line of text above the airplane.
        if (status == null) const SizedBox(height: 36),
        if (status != null && status != 'past') ...[
          const SizedBox(height: AppSpacing.sm),
          TagPill(
            status[0].toUpperCase() + status.substring(1),
            color: theme.colorScheme.primary,
            background: theme.colorScheme.surface,
          ),
        ],
      ],
    );
  }
}
