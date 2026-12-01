import 'package:flutter/material.dart';

/// On wide screens (desktop browsers, tablets) shows the phone layout centered at [maxWidth].
class AppFrame extends StatelessWidget {
  static const breakpoint = 600.0;
  static const maxWidth = 560.0;

  final Widget child;

  const AppFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width <= breakpoint) return child;
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(border: Border.symmetric(vertical: BorderSide(color: scheme.outlineVariant))),
          child: SizedBox(
            width: maxWidth,
            child: ClipRect(
              child: MediaQuery(data: media.copyWith(size: Size(maxWidth, media.size.height)), child: child),
            ),
          ),
        ),
      ),
    );
  }
}
