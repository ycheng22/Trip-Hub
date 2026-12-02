import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/time/zoned_time.dart';
import '../../../../domain/entities/card.dart';
import '../../providers/minute_ticker_provider.dart';
import '../../providers/notification_provider.dart';
import '../../services/notification_service.dart';
import '../../services/reminder_builder.dart';
import '../../services/trip_zones.dart';

/// Every reminder of the trip with its state: scheduled, passed, unconfirmed or blocked.
class RemindersSection extends ConsumerWidget {
  final String tripId;
  final List<TripCard> cards;
  final void Function(String cardId) onOpenCard;

  const RemindersSection({super.key, required this.tripId, required this.cards, required this.onOpenCard});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final zones = ref.watch(tripZonesProvider(tripId)).value;
    if (zones == null) return const SizedBox.shrink();
    final status = ref.watch(notificationStatusProvider).value ?? NotificationStatus.ready;
    final now = ref.watch(minuteTickerProvider).value ?? DateTime.now().toUtc();
    final items = buildReminders(cards, now, zones, status);

    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    final denied = status == NotificationStatus.notificationsDenied;
    final unsupported = status == NotificationStatus.unsupported;

    Widget chip(ReminderItem item) {
      final (IconData icon, String text, Color color) = switch (item.state) {
        ReminderState.scheduled => unsupported
            ? (AppIcons.clock, 'Planned', semantic.dataUnavailable)
            : (AppIcons.bellRing, 'Scheduled', semantic.statusNormal),
        ReminderState.passed => (AppIcons.history, 'Passed', semantic.dataUnavailable),
        ReminderState.timeUnconfirmed => (
            AppIcons.triangleAlert,
            'Time unconfirmed, reminder not set',
            semantic.timeUnconfirmed
          ),
        ReminderState.permissionMissing => (
            AppIcons.bellOff,
            'Notifications are off',
            theme.colorScheme.error
          ),
      };
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Flexible(child: Text(text, style: theme.textTheme.labelSmall?.copyWith(color: color))),
        ],
      );
    }

    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Icon(AppIcons.bell, color: theme.colorScheme.secondary),
        title: Text('Reminders', style: theme.textTheme.titleMedium),
        childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (unsupported)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text(
                'Reminders are sent on the Android app.',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          if (denied)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: OutlinedButton.icon(
                icon: const Icon(AppIcons.bellRing, size: 18),
                label: const Text('Enable notifications'),
                onPressed: () async {
                  final service = ref.read(notificationServiceProvider);
                  await service.requestPermissions();
                  ref.invalidate(notificationStatusProvider);
                  // Android stops showing the prompt after repeated denials; point to the system setting.
                  if (await service.status() == NotificationStatus.notificationsDenied && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Turn on notifications for TripHub in the system settings (Apps > TripHub > Notifications).'),
                    ));
                  }
                },
              ),
            ),
          if (items.isEmpty)
            Text(
              'Nothing to remind yet. Add flights, rentals or hotels with confirmed times.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            )
          else
            for (final item in items)
              InkWell(
                onTap: item.state == ReminderState.timeUnconfirmed ? () => onOpenCard(item.cardId) : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: theme.colorScheme.surfaceContainerHighest))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(top: 7, right: 10),
                        decoration: BoxDecoration(
                          color: item.isDeadline ? semantic.deadlineDot : theme.colorScheme.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.subject.isEmpty ? item.title : '${item.title}, ${item.subject}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: item.isDeadline ? semantic.deadlineCriticalHighlight : theme.colorScheme.primary,
                              ),
                            ),
                            Text(formatZoned(item.triggerUtc, item.zone),
                                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            const SizedBox(height: 2),
                            chip(item),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
