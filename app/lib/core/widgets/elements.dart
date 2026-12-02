import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_spacing.dart';
import '../theme/item_kind.dart';

/// Round icon of an itinerary item.
class ItemIcon extends StatelessWidget {
  final ItemKind kind;
  final double size;

  const ItemIcon(this.kind, {super.key, this.size = 42});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: kind.tint, shape: BoxShape.circle),
        child: Icon(kind.icon, size: size / 2, color: kind.color),
      );
}

/// Small label on a tinted background.
class TagPill extends StatelessWidget {
  final String text;
  final Color color;
  final Color background;
  final IconData? icon;

  /// Square corners for values (codes, deadlines), round for states ("Tomorrow").
  final bool square;

  const TagPill(
    this.text, {
    super.key,
    required this.color,
    required this.background,
    this.icon,
    this.square = false,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: square ? 9 : 8, vertical: 2),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(square ? AppRadius.chip : 13),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 5)],
            Flexible(child: Text(text, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color))),
          ],
        ),
      );
}

/// "AI scan" tag for things a ticket scan can fill.
class AiScanTag extends StatelessWidget {
  const AiScanTag({super.key});

  @override
  Widget build(BuildContext context) =>
      const TagPill('AI scan', color: AppColors.success, background: AppColors.successBase, icon: AppIcons.sparkle);
}

/// One choice out of two or three, as a white pill on a soft track.
class SegmentedToggle<T> extends StatelessWidget {
  final List<(T value, String label, IconData? icon)> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  const SegmentedToggle({super.key, required this.segments, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.track, borderRadius: BorderRadius.circular(AppRadius.button)),
      child: Row(
        children: [
          for (final (value, label, icon) in segments)
            Expanded(
              child: Semantics(
                button: true,
                inMutuallyExclusiveGroup: true,
                selected: value == selected,
                child: Material(
                  color: value == selected ? AppColors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(11),
                    onTap: () => onChanged(value),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (icon != null && value == selected) ...[
                            Icon(icon, size: 18, color: AppColors.deep),
                            const SizedBox(width: 7),
                          ],
                          Flexible(
                            child: Text(
                              label,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelLarge
                                  ?.copyWith(color: value == selected ? AppColors.deep : AppColors.muted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A form field with its label above it.
class LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const LabeledField(this.label, {super.key, required this.child});

  @override
  Widget build(BuildContext context) => MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(
                label,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w600, color: AppColors.muted),
              ),
            ),
            child,
          ],
        ),
      );
}
