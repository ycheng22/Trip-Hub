import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../domain/entities/trip.dart';
import '../providers/trip_provider.dart';

/// Opens a trip by id when there is no in-memory trip (browser refresh, shared link).
class TripRoutePage extends ConsumerWidget {
  final String tripId;
  final Widget Function(Trip trip) builder;

  const TripRoutePage({super.key, required this.tripId, required this.builder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripByIdProvider(tripId));
    if (trip.hasValue && trip.value != null) return builder(trip.value!);
    if (trip.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(trip.hasError ? 'Could not load this trip' : 'Trip not found'),
            const SizedBox(height: AppSpacing.md),
            FilledButton(onPressed: () => context.go('/'), child: const Text('My trips')),
          ],
        ),
      ),
    );
  }
}
