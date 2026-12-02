import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/time/zoned_time.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/minute_ticker_provider.dart';
import '../../services/next_up_calculator.dart';
import '../../services/trip_zones.dart';

/// "Bag drop closes, 5:12 PM EST, in 52 min" — the next thing the traveler has to do.
class NextUpBanner extends ConsumerWidget {
  final String tripId;
  final List<TripCard> cards;
  final void Function(String cardId) onOpenCard;

  const NextUpBanner({super.key, required this.tripId, required this.cards, required this.onOpenCard});

  static IconData _icon(NextUpKind k) => switch (k) {
        NextUpKind.checkIn => AppIcons.userCheck,
        NextUpKind.bagDrop => AppIcons.luggage,
        NextUpKind.departure => AppIcons.planeTakeoff,
        NextUpKind.carPickup || NextUpKind.carReturn => AppIcons.car,
        NextUpKind.hotelCheckIn || NextUpKind.hotelCheckOut => AppIcons.bed,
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
    final muted = theme.colorScheme.onSurfaceVariant;
    final tint = next.isDeadline ? semantic.deadlineCriticalBase : semantic.countdownBase;
    final accent = next.isDeadline ? semantic.deadlineCriticalHighlight : semantic.countdownHighlight;

    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: next.isDeadline ? accent : semantic.countdownBorder),
      ),
      child: InkWell(
        onTap: () => onOpenCard(next.cardId),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
                child: Icon(_icon(next.kind), color: accent, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Next up', style: theme.textTheme.labelMedium?.copyWith(color: muted)),
                    Text(next.title,
                        style: theme.textTheme.titleMedium?.copyWith(color: next.isDeadline ? accent : null)),
                    Text.rich(
                      TextSpan(children: [
                        TextSpan(text: '${formatZoned(next.atUtc, next.zone)}, '),
                        TextSpan(
                          text: formatCountdown(next.atUtc.difference(now)),
                          style: TextStyle(color: accent, fontWeight: FontWeight.w700),
                        ),
                      ]),
                      style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                    ),
                    if (!next.confirmed)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.xs),
                        child: Row(
                          children: [
                            Icon(AppIcons.triangleAlert, size: 16, color: semantic.timeUnconfirmed),
                            const SizedBox(width: AppSpacing.xs),
                            Flexible(
                              child: Text('Time unconfirmed, reminder not set',
                                  style: theme.textTheme.bodySmall?.copyWith(color: semantic.timeUnconfirmed)),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Icon(AppIcons.chevronRight, size: 20, color: muted),
            ],
          ),
        ),
      ),
    );
  }
}
