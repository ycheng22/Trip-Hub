import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/elements.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(appSettingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text('Display', style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  const Icon(AppIcons.thermometer),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Text('Temperature', style: theme.textTheme.bodyLarge)),
                  SizedBox(
                    width: 132,
                    child: SegmentedToggle<TemperatureUnit>(
                      segments: const [
                        (TemperatureUnit.fahrenheit, '°F', null),
                        (TemperatureUnit.celsius, '°C', null),
                      ],
                      selected: settings.temperatureUnit,
                      onChanged: ref.read(appSettingsProvider.notifier).setTemperatureUnit,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Saved on this device.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
