import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// On wide screens (desktop browsers, tablets) shows the phone layout centered at [maxWidth].
/// A [fullBleed] page (login) uses the whole window and centers its own content.
class AppFrame extends StatelessWidget {
  static const breakpoint = 600.0;
  static const maxWidth = 560.0;

  final Widget child;
  final bool fullBleed;

  const AppFrame({super.key, required this.child, this.fullBleed = false});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width <= breakpoint) return child;
    final width = fullBleed ? media.size.width : maxWidth;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.sky, AppColors.skyPale],
        ),
      ),
      child: Center(
        child: SizedBox(
          width: width,
          child: ClipRect(
            child: MediaQuery(data: media.copyWith(size: Size(width, media.size.height)), child: child),
          ),
        ),
      ),
    );
  }
}
