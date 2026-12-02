import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../data/repositories/card_repository_impl.dart' show cardImagesDaoProvider;
import 'stored_image.dart';

/// Opens one device-local image full screen (pinch to zoom). Shows a note if the file is gone.
Future<void> showCardImage(BuildContext context, String relPath) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      insetPadding: const EdgeInsets.all(AppSpacing.md),
      child: InteractiveViewer(
        child: StoredImage(
          relPath,
          missing: const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Text('Image no longer on this device'),
          ),
        ),
      ),
    ),
  );
}

/// Horizontal thumbnails of a card's saved photos plus not-yet-saved ones, with an "Add photo" tile.
class CardImageStrip extends ConsumerWidget {
  final String? cardId; // null for a card that has not been saved yet
  final List<String> pendingPaths;
  final VoidCallback onAdd;

  const CardImageStrip({super.key, required this.cardId, required this.pendingPaths, required this.onAdd});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final saved = cardId == null
        ? const <String>[]
        : (ref.watch(_stripImagesProvider(cardId!)).value ?? const <String>[]);
    final paths = [...pendingPaths, ...saved];

    Widget thumb(String relPath) => Padding(
          padding: const EdgeInsets.only(right: AppSpacing.sm),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.row),
            onTap: () => showCardImage(context, relPath),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.row),
              child: SizedBox(
                width: 84,
                height: 84,
                child: StoredImage(
                  relPath,
                  fit: BoxFit.cover,
                  cacheWidth: 252,
                  missing: ColoredBox(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Icon(AppIcons.imageOff, color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            ),
          ),
        );

    return SizedBox(
      height: 84,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...paths.map(thumb),
          InkWell(
            borderRadius: BorderRadius.circular(AppRadius.row),
            onTap: onAdd,
            child: Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.outline),
                borderRadius: BorderRadius.circular(AppRadius.row),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(AppIcons.camera, color: theme.colorScheme.primary),
                  const SizedBox(height: 4),
                  Text('Add photo', style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final _stripImagesProvider = StreamProvider.autoDispose.family<List<String>, String>(
  (ref, cardId) => ref.watch(cardImagesDaoProvider).watchImages(cardId),
);
