import '../../../core/theme/app_spacing.dart';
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
        title: const Text('My Trips'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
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

              final textColor = isExpired ? theme.colorScheme.onSurfaceVariant : theme.colorScheme.onSurface;

              return Card(
                // cardTheme sets margin to bottom: md, but we use ListView.separated here, 
                // so let's clear card margin to avoid double spacing.
                margin: EdgeInsets.zero,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  onTap: () {
                    context.push('/trips/${trip.tripId}', extra: trip);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trip.name ?? 'Unnamed Trip',
                                style: theme.textTheme.titleMedium?.copyWith(color: textColor),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              _TripSubtitle(trip: trip, color: textColor),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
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
                Icon(Icons.cloud_off_outlined, size: 40, color: theme.colorScheme.onSurfaceVariant),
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
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
    );
  }
}


/// "CLT → LGA · Sep 4 – Sep 9, 2026 · in 12 days", derived from the trip's cached cards.
class _TripSubtitle extends ConsumerWidget {
  final Trip trip;
  final Color color;

  const _TripSubtitle({required this.trip, required this.color});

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
    final parts = [summary.routeLabel, summary.dateRangeLabel].whereType<String>().toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(parts.isEmpty ? 'No dates yet' : parts.join(' · '),
            style: theme.textTheme.bodyLarge?.copyWith(color: color)),
        if (status != null && status != 'past') ...[
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.chip),
            ),
            child: Text(status[0].toUpperCase() + status.substring(1),
                style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
          ),
        ],
      ],
    );
  }
}
