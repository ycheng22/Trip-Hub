import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/time/zoned_time.dart';
import '../../../../core/widgets/elements.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../domain/entities/card.dart';
import '../../services/timeline_builder.dart';

/// The trip's items in time order, grouped by local day; past days are collapsed.
class TimelineSection extends StatelessWidget {
  final TimelineModel model;
  final DateTime nowUtc;
  final Widget Function(TripCard card) buildTile;
  final VoidCallback onAddItem;

  const TimelineSection({
    super.key,
    required this.model,
    required this.nowUtc,
    required this.buildTile,
    required this.onAddItem,
  });

  String? _relativeLabel(TimelineDay day) {
    final today = localDate(nowUtc, day.zone);
    final diff = day.date.difference(today).inDays;
    return switch (diff) {
      0 => 'Today',
      1 => 'Tomorrow',
      _ => null,
    };
  }

  Widget _heading(BuildContext context, String text, {String? chip}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md, bottom: AppSpacing.sm),
      child: Row(
        children: [
          Text(text, style: theme.textTheme.titleSmall),
          if (chip != null) ...[
            const SizedBox(width: AppSpacing.sm),
            TagPill(chip, color: theme.colorScheme.onPrimary, background: theme.colorScheme.primary),
          ],
        ],
      ),
    );
  }

  /// A day's cards with a thin line joining their icons; the cards cover it, so it shows in the gaps.
  Widget _linked(List<Widget> tiles) => Stack(
        children: [
          if (tiles.length > 1)
            const Positioned(
              left: 34,
              top: AppSpacing.xxl,
              bottom: AppSpacing.xxl,
              width: 2,
              child: ColoredBox(color: AppColors.sky),
            ),
          Column(children: tiles),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final upcoming = model.days.where((d) => !d.isPast).toList();
    final past = model.days.where((d) => d.isPast).toList();
    final upcomingCount =
        upcoming.fold<int>(0, (n, d) => n + d.entries.length) + model.unscheduled.length + model.ideas.length;
    final pastCount = past.fold<int>(0, (n, d) => n + d.entries.length);

    List<Widget> dayWidgets(List<TimelineDay> days) => [
          for (final d in days) ...[
            _heading(context, DateFormat('EEE, MMM d').format(d.date), chip: d.isPast ? null : _relativeLabel(d)),
            _linked(d.entries.map((e) => buildTile(e.card)).toList()),
          ],
        ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Itinerary ($upcomingCount)', style: theme.textTheme.titleLarge),
            TextButton.icon(
              onPressed: onAddItem,
              icon: const Icon(AppIcons.plus),
              label: const Text('Add item'),
            ),
          ],
        ),
        ...dayWidgets(upcoming),
        if (model.unscheduled.isNotEmpty) ...[
          _heading(context, 'No date yet'),
          ...model.unscheduled.map(buildTile),
        ],
        if (model.ideas.isNotEmpty) ...[
          _heading(context, 'Ideas'),
          ...model.ideas.map(buildTile),
        ],
        if (past.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          ExpansionTile(
            title: Text('Past items ($pastCount)', style: theme.textTheme.titleMedium),
            initiallyExpanded: false,
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding: EdgeInsets.zero,
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: dayWidgets(past),
          ),
        ],
      ],
    );
  }
}
