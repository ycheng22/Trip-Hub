import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../data/remote/dto/external_dtos.dart';
import '../../providers/external_data_provider.dart';

/// Airport-level FAA status. Never shows "normal" unless the backend says so.
class FaaStatusStrip extends ConsumerWidget {
  final String iata;

  const FaaStatusStrip({super.key, required this.iata});

  static const disclaimer = 'Airport-level status. Not your specific flight.';

  static String describe(FaaEventDto e) {
    final label = switch (e.type) {
      'ground_stop' => 'Ground stop',
      'ground_delay' => 'Ground delay',
      'departure_delay' => 'Departure delays',
      'arrival_delay' => 'Arrival delays',
      'closure' => 'Closure',
      _ => 'Advisory',
    };
    final parts = <String>[label];
    if (e.reason != null && e.type != 'closure') parts.add(e.reason!);
    if (e.type == 'ground_delay' && e.avgDelay != null) parts.add('avg ${e.avgDelay}');
    if ((e.type == 'departure_delay' || e.type == 'arrival_delay') && e.avgDelay != null) {
      parts.add(e.maxDelay != null ? '${e.avgDelay}–${e.maxDelay}' : e.avgDelay!);
    }
    if (e.type == 'ground_stop' && e.endTime != null) parts.add('until ${e.endTime}');
    if (e.type == 'closure' && e.endTime != null) parts.add('reopens ${e.endTime}');
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    final async = ref.watch(faaStatusProvider(iata));

    Widget line(IconData icon, String text, Color color) => Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: AppSpacing.xs),
              Expanded(child: Text(text, style: theme.textTheme.bodySmall?.copyWith(color: color))),
            ],
          ),
        );

    final List<Widget> lines = async.when(
      loading: () => [line(Icons.flight_takeoff, 'Checking FAA status at $iata…', semantic.dataUnavailable)],
      error: (_, _) => [line(Icons.help_outline, 'FAA status unavailable', semantic.dataUnavailable)],
      data: (s) => switch (s.state) {
        'normal' => [line(Icons.check_circle_outline, 'No FAA delays reported at $iata', semantic.statusNormal)],
        'events' => s.events
            .map((e) => line(Icons.warning_amber_rounded, describe(e), semantic.deadlineCriticalHighlight))
            .toList(),
        _ => [line(Icons.help_outline, 'FAA status unavailable', semantic.dataUnavailable)],
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...lines,
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 2),
          child: Text(disclaimer,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 11)),
        ),
      ],
    );
  }
}
