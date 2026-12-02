import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/repositories/card_repository_impl.dart' show cardImagesDaoProvider;
import 'stored_image.dart';

final _cardImagesProvider = StreamProvider.autoDispose.family<List<String>, String>(
  (ref, cardId) => ref.watch(cardImagesDaoProvider).watchImages(cardId),
);

/// Swipeable gallery of the original (device-local) images attached to a card.
class CardImageGallery extends ConsumerWidget {
  final String cardId;

  const CardImageGallery({super.key, required this.cardId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final async = ref.watch(_cardImagesProvider(cardId));

    Widget message(IconData icon, String text) => Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 40, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(height: AppSpacing.sm),
                Text(text,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
        );

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => message(AppIcons.imageOff, 'Could not load images'),
      data: (paths) {
        if (paths.isEmpty) {
          return message(AppIcons.image, 'No original images yet. Scan a ticket to add one.');
        }
        return PageView.builder(
          itemCount: paths.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Expanded(
                  child: InteractiveViewer(
                    child: StoredImage(
                      paths[i],
                      missing: message(AppIcons.imageOff, 'Image no longer on this device'),
                    ),
                  ),
                ),
                if (paths.length > 1)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Text('${i + 1} / ${paths.length}', style: theme.textTheme.labelMedium),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
