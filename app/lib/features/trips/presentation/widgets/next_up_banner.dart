import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/time/zoned_time.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/minute_ticker_provider.dart';
import '../../services/next_up_calculator.dart';
import '../../services/trip_zones.dart';

/// "Bag drop closes · 5:12 PM EST · in 52 min" — the next thing the traveler has to do.
class NextUpBanner extends ConsumerWidget {
  final String tripId;
  final List<TripCard> cards;
  final void Function(String cardId) onOpenCard;

  const NextUpBanner({super.key, required this.tripId, required this.cards, required this.onOpenCard});

  static IconData _icon(NextUpKind k) => switch (k) {
        NextUpKind.checkIn => Icons.how_to_reg_outlined,
        NextUpKind.bagDrop => Icons.luggage_outlined,
        NextUpKind.departure => Icons.flight_takeoff,
        NextUpKind.carPickup || NextUpKind.carReturn => Icons.directions_car_outlined,
        NextUpKind.hotelCheckIn || NextUpKind.hotelCheckOut => Icons.hotel_outlined,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final zones = ref.watch(tripZonesProvider(tripId)).value;
    if (zones == null) return const SizedBox.shrink();
    final now = ref.watch(minuteTickerProvider).value ?? DateTime.now().toUtc();
    final next = NextUpCalculator.pick(cards, now, zones);
    if (next == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    final bg = next.isDeadline ? semantic.deadlineCriticalBase : theme.colorScheme.primaryContainer;
    final fg = next.isDeadline ? semantic.deadlineCriticalHighlight : theme.colorScheme.onPrimaryContainer;

    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      color: bg,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: () => onOpenCard(next.cardId),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Icon(_icon(next.kind), color: fg, size: 28),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('NEXT UP', style: theme.textTheme.labelSmall?.copyWith(color: fg, letterSpacing: 1.2)),
                    Text(next.title,
                        style: theme.textTheme.titleMedium?.copyWith(color: fg, fontWeight: FontWeight.bold)),
                    Text(
                      '${formatZoned(next.atUtc, next.zone)} · ${formatCountdown(next.atUtc.difference(now))}',
                      style: theme.textTheme.bodyMedium?.copyWith(color: fg),
                    ),
                    if (!next.confirmed)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.xs),
                        child: Row(
                          children: [
                            Icon(Icons.warning_amber_rounded, size: 16, color: semantic.timeUnconfirmed),
                            const SizedBox(width: AppSpacing.xs),
                            Text('Time unconfirmed, reminder not set',
                                style: theme.textTheme.bodySmall?.copyWith(color: semantic.timeUnconfirmed)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}
