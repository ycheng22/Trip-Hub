import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/settings/app_settings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../providers/external_data_provider.dart';

/// Compact one-line forecast for an airport at a given time (real data from the backend).
class WeatherStrip extends ConsumerWidget {
  final String iata;
  final DateTime atUtc;
  final String label;

  const WeatherStrip({super.key, required this.iata, required this.atUtc, required this.label});

  static IconData iconFor(int? code) {
    if (code == null) return Icons.cloud_outlined;
    if (code == 0) return Icons.wb_sunny_outlined;
    if (code <= 3) return Icons.wb_cloudy_outlined;
    if (code == 45 || code == 48) return Icons.foggy;
    if (code >= 71 && code <= 77 || code == 85 || code == 86) return Icons.ac_unit;
    if (code >= 95) return Icons.thunderstorm_outlined;
    return Icons.water_drop_outlined;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    // Key the provider by the hour so tiny time differences share one request.
    final hour = DateTime.utc(atUtc.year, atUtc.month, atUtc.day, atUtc.hour);
    final async = ref.watch(weatherProvider(iata, hour));
    final unit = ref.watch(appSettingsProvider).temperatureUnit;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: async.when(
        loading: () => Container(
          height: 16,
          width: 180,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppRadius.chip),
          ),
        ),
        error: (_, _) => Row(
          children: [
            Icon(Icons.cloud_off_outlined, size: 16, color: semantic.dataUnavailable),
            const SizedBox(width: AppSpacing.xs),
            Text('$label · Weather unavailable',
                style: theme.textTheme.bodySmall?.copyWith(color: semantic.dataUnavailable)),
          ],
        ),
        data: (w) {
          final parts = <String>[
            label,
            formatTemperature(w.tempF, unit),
            w.condition,
            if (w.precipProbability != null && w.precipProbability! > 0) '${w.precipProbability}% precip',
          ];
          return Row(
            children: [
              Icon(iconFor(w.weatherCode), size: 16, color: theme.colorScheme.primary),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(parts.join(' · '),
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          );
        },
      ),
    );
  }
}
