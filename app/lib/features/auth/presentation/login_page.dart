import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/dusk_sky.dart';
import '../../demo/server_wake_notice.dart';
import '../providers/auth_provider.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  /// The app theme with light text and buttons for the dark sky.
  static ThemeData _onSky(ThemeData base) => base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: Colors.white,
      onPrimary: AppColors.deep,
      onSurfaceVariant: AppColors.skyInk,
      error: AppColors.skyPeach,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.deep,
        disabledBackgroundColor: Colors.white.withValues(alpha: 0.55),
        disabledForegroundColor: AppColors.deep,
        iconColor: AppColors.slate,
      ).merge(base.filledButtonTheme.style),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        disabledForegroundColor: AppColors.skyInk,
        backgroundColor: SkyScene.login.colors.first.withValues(alpha: 0.35),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.55)),
      ).merge(base.outlinedButtonTheme.style),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        iconColor: AppColors.skyPeach,
      ).merge(base.textButtonTheme.style),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: Colors.white,
      linearTrackColor: Colors.white.withValues(alpha: 0.25),
    ),
    dividerTheme: DividerThemeData(color: Colors.white.withValues(alpha: 0.28), thickness: 1),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = _onSky(Theme.of(context));
    final isLoading = ref.watch(authControllerProvider).isLoading;
    final auth = ref.read(authControllerProvider.notifier);
    final small = theme.textTheme.bodySmall?.copyWith(color: AppColors.skyInk);

    ref.listen(authControllerProvider, (_, state) {
      if (state.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(authErrorMessage(state.error!))));
      }
    });

    const demoLabel = Text('Try demo (no sign-up)');
    const googleLabel = Text('Sign in with Google');
    final onDemo = isLoading ? null : auth.signInAsDemo;
    final onGoogle = isLoading ? null : auth.signInWithGoogle;

    // Light status-bar icons over the dark sky (Android).
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: SkyScene.login.colors.first,
        body: SizedBox.expand(
          child: DuskSky(
            scene: SkyScene.login,
            child: Theme(
              data: theme,
              child: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    clipBehavior: Clip.none,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Center(child: DuskPlane()),
                          const SizedBox(height: AppSpacing.xl),
                          Text(
                            'TripHub',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineLarge?.copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Every detail of a flight trip in one place.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.skyInk),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          if (kIsWeb) ...[
                            FilledButton.icon(
                              onPressed: onDemo,
                              icon: const Icon(AppIcons.planeTakeoff),
                              label: demoLabel,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              'Your own private copy of a sample trip, with live weather and airport status.',
                              textAlign: TextAlign.center,
                              style: small,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            TextButton.icon(
                              onPressed: () => launchUrl(Uri.base.resolve('/demo.mp4')),
                              icon: const Icon(AppIcons.circlePlay),
                              label: const Text('Watch the 60-second video'),
                            ),
                          ],
                          const ServerWakeNotice(),
                          SizedBox(height: 4, child: isLoading ? const LinearProgressIndicator() : null),
                          if (kIsWeb) ...[
                            const SizedBox(height: AppSpacing.md),
                            Row(
                              children: [
                                const Expanded(child: Divider()),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                                  child: Text('Have an account?', style: small),
                                ),
                                const Expanded(child: Divider()),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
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
            ),
          ),
        ),
      ),
    );
  }
}
