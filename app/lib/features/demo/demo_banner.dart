import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/theme/semantic_colors.dart';
import '../auth/providers/auth_provider.dart';
import 'demo_provider.dart';

/// Asks before a demo visitor loses their sandbox. True = go ahead.
Future<bool> confirmLeaveDemo(BuildContext context, {required String title, required String action}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: const Text('Your current demo trips and changes will no longer be reachable.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(action)),
      ],
    ),
  );
  return ok ?? false;
}

/// Shown to demo visitors above the trip list and trip page.
class DemoBanner extends ConsumerWidget {
  const DemoBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(isDemoProvider)) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final semantic = theme.extension<SemanticColors>()!;
    return Material(
      color: semantic.noteBlueBase,
      child: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.xs),
        child: Row(
          children: [
            Icon(Icons.science_outlined, size: 18, color: semantic.noteBlueText),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                'Demo: your private sandbox, deleted after 7 days',
                style: theme.textTheme.bodySmall?.copyWith(color: semantic.noteBlueText),
              ),
            ),
            TextButton(
              onPressed: () async {
                if (!await confirmLeaveDemo(context, title: 'Start over?', action: 'Start over')) return;
                if (!context.mounted) return;
                final auth = ref.read(authControllerProvider.notifier);
                context.go('/');
                await auth.restartDemo();
              },
              child: const Text('Start over'),
            ),
          ],
        ),
      ),
    );
  }
}
