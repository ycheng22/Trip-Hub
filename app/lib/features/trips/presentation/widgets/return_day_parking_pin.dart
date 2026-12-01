import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../data/repositories/card_repository_impl.dart' show cardImagesDaoProvider;
import '../../../../domain/entities/card.dart';
import 'card_image_strip.dart';
import 'place_actions.dart';
import 'stored_image.dart';

final _pinImagesProvider = StreamProvider.autoDispose.family<List<String>, String>(
  (ref, cardId) => ref.watch(cardImagesDaoProvider).watchImages(cardId),
);

/// "Where did I park?" — shown on the day the return flight lands.
class ReturnDayParkingPin extends ConsumerWidget {
  final ParkingCard parking;

  const ReturnDayParkingPin({super.key, required this.parking});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final images = ref.watch(_pinImagesProvider(parking.id)).value ?? const <String>[];
    final spot = parking.spotNumber?.trim() ?? '';
    final landmark = parking.landmark?.trim() ?? '';

    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      color: theme.colorScheme.secondaryContainer,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_parking, color: theme.colorScheme.onSecondaryContainer),
                const SizedBox(width: AppSpacing.sm),
                Text('YOUR CAR IS HERE',
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: theme.colorScheme.onSecondaryContainer, letterSpacing: 1.2)),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(parking.lotName?.trim().isNotEmpty == true ? parking.lotName!.trim() : 'Parking',
                style: theme.textTheme.titleLarge
                    ?.copyWith(color: theme.colorScheme.onSecondaryContainer, fontWeight: FontWeight.bold)),
            if (spot.isNotEmpty || landmark.isNotEmpty)
              Text([if (spot.isNotEmpty) 'Spot $spot', if (landmark.isNotEmpty) landmark].join(' · '),
                  style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSecondaryContainer)),
            if (images.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.card),
                onTap: () => showCardImage(context, images.first),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  child: SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: StoredImage(
                      images.first,
                      fit: BoxFit.cover,
                      cacheWidth: 900,
                      missing: ColoredBox(
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: const Center(child: Text('Image no longer on this device')),
                      ),
                    ),
                  ),
                ),
              ),
            ],
            PlaceActions(address: parking.address ?? parking.lotName, phone: parking.shuttlePhone),
          ],
        ),
      ),
    );
  }
}
