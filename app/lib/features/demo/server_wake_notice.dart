import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_icons.dart';
import '../../core/theme/app_spacing.dart';
import 'server_wake_provider.dart';

/// "Waking up server…" / "Server is not responding"; nothing when the server is up.
class ServerWakeNotice extends ConsumerWidget {
  const ServerWakeNotice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wake = ref.watch(serverWakeStateProvider);
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return switch (wake) {
      ServerWake.checking || ServerWake.awake => const SizedBox.shrink(),
      ServerWake.waking => Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2)),
              const SizedBox(width: AppSpacing.sm),
              Flexible(child: Text('Waking up server… (the first visit can take ~20 s)', style: style)),
            ],
          ),
        ),
      ServerWake.unreachable => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(AppIcons.cloudOff, size: 16, color: theme.colorScheme.error),
            const SizedBox(width: AppSpacing.sm),
            Flexible(child: Text('Server is not responding', style: style)),
            TextButton(
              onPressed: () => ref.read(serverWakeStateProvider.notifier).retry(),
              child: const Text('Retry'),
            ),
          ],
        ),
    };
  }
}
