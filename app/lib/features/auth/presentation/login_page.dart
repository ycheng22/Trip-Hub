import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_spacing.dart';
import '../../demo/server_wake_notice.dart';
import '../providers/auth_provider.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isLoading = ref.watch(authControllerProvider).isLoading;
    final auth = ref.read(authControllerProvider.notifier);
    final muted = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);

    ref.listen(authControllerProvider, (_, state) {
      if (state.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(authErrorMessage(state.error!))));
      }
    });

    const demoLabel = Text('Try demo (no sign-up)');
    const googleLabel = Text('Sign in with Google');
    final onDemo = isLoading ? null : auth.signInAsDemo;
    final onGoogle = isLoading ? null : auth.signInWithGoogle;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.flight, size: 56, color: theme.colorScheme.primary),
                  const SizedBox(height: AppSpacing.sm),
                  Text('TripHub',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.xs),
                  Text('Every detail of a flight trip in one place.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.xl),
                  if (kIsWeb) ...[
                    FilledButton.icon(onPressed: onDemo, icon: const Icon(Icons.flight_takeoff), label: demoLabel),
                    const SizedBox(height: AppSpacing.xs),
                    Text('Your own private copy of a sample trip, with live weather and airport status.',
                        textAlign: TextAlign.center, style: muted),
                    const SizedBox(height: AppSpacing.md),
                    TextButton.icon(
                      onPressed: () => launchUrl(Uri.base.resolve('/demo.mp4')),
                      icon: const Icon(Icons.play_circle_outline),
                      label: const Text('Watch the 60-second video'),
                    ),
                  ],
                  const ServerWakeNotice(),
                  SizedBox(height: 4, child: isLoading ? const LinearProgressIndicator() : null),
                  if (kIsWeb) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Row(children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                        child: Text('Have an account?', style: theme.textTheme.bodySmall),
                      ),
                      const Expanded(child: Divider()),
                    ]),
                    const SizedBox(height: AppSpacing.lg),
                    OutlinedButton(onPressed: onGoogle, child: googleLabel),
                  ] else ...[
                    FilledButton(onPressed: onGoogle, child: googleLabel),
                    const SizedBox(height: AppSpacing.lg),
                    OutlinedButton(onPressed: onDemo, child: demoLabel),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
