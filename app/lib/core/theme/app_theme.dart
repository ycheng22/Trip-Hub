import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_icons.dart';
import 'app_spacing.dart';
import 'app_typography.dart';
import 'semantic_colors.dart';

class AppTheme {
  static OutlineInputBorder _fieldBorder(Color color, [double width = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: BorderSide(color: color, width: width),
      );

  static RoundedRectangleBorder _rounded(double radius, [BorderSide side = BorderSide.none]) =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius), side: side);

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.deep,
      onPrimary: Colors.white,
      primaryContainer: AppColors.mist,
      onPrimaryContainer: AppColors.deep,
      secondary: AppColors.slate,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.skyPale,
      onSecondaryContainer: AppColors.deep,
      tertiary: AppColors.check,
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.successBase,
      onTertiaryContainer: AppColors.success,
      error: AppColors.red,
      onError: Colors.white,
      errorContainer: AppColors.redBase,
      onErrorContainer: AppColors.red,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.surface,
      surfaceContainer: AppColors.surface,
      surfaceContainerHigh: AppColors.surface,
      surfaceContainerHighest: AppColors.divider,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.fieldBorder,
      outlineVariant: AppColors.cardBorder,
      inverseSurface: AppColors.ink,
      onInverseSurface: Colors.white,
      surfaceTint: Colors.transparent,
    );
    final base = AppTypography.textTheme.apply(bodyColor: AppColors.ink, displayColor: AppColors.deep);
    final text = base.copyWith(
      bodySmall: base.bodySmall!.copyWith(color: AppColors.ink),
      headlineSmall: base.headlineSmall!.copyWith(color: AppColors.deep),
      titleLarge: base.titleLarge!.copyWith(color: AppColors.deep),
      titleMedium: base.titleMedium!.copyWith(color: AppColors.deep),
      titleSmall: base.titleSmall!.copyWith(color: AppColors.deep),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.ground,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fontFamilyFallback,
      textTheme: text,
      iconTheme: const IconThemeData(color: AppColors.slate, size: 22),

      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: _rounded(AppRadius.card, const BorderSide(color: AppColors.cardBorder)),
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.ground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: AppSpacing.sm,
        iconTheme: const IconThemeData(color: AppColors.deep, size: 21),
        actionsIconTheme: const IconThemeData(color: AppColors.deep, size: 21),
        titleTextStyle: text.titleLarge!.copyWith(fontSize: 18, height: 24 / 18),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: const Icon(AppIcons.arrowLeft, size: 20, color: AppColors.deep),
        ),
        closeButtonIconBuilder: (_) => const Icon(AppIcons.x),
      ),
      tabBarTheme: TabBarThemeData(
        labelStyle: text.labelLarge,
        unselectedLabelStyle: text.labelLarge,
        labelColor: AppColors.deep,
        unselectedLabelColor: AppColors.muted,
        indicatorColor: AppColors.deep,
        dividerColor: AppColors.cardBorder,
      ),
      dividerTheme: const DividerThemeData(color: AppColors.divider, thickness: 1),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: _rounded(AppRadius.button),
          textStyle: text.labelLarge,
          iconSize: 19,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          backgroundColor: AppColors.surface,
          side: const BorderSide(color: AppColors.fieldBorder),
          minimumSize: const Size(0, 50),
          shape: _rounded(AppRadius.button),
          textStyle: text.labelLarge,
          iconSize: 19,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.deep,
          minimumSize: const Size(0, 44),
          shape: _rounded(AppRadius.button),
          textStyle: text.labelLarge,
          iconSize: 18,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.deep,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: const StadiumBorder(),
        extendedTextStyle: text.labelLarge,
        iconSize: 22,
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.check : AppColors.surface,
        ),
        checkColor: const WidgetStatePropertyAll(Colors.white),
        side: const BorderSide(color: AppColors.muted, width: 1.5),
        shape: _rounded(4),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.check : AppColors.fieldBorder,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: AppColors.slate,
        titleTextStyle: text.bodyLarge!.copyWith(fontWeight: FontWeight.w600, color: AppColors.deep),
        subtitleTextStyle: text.bodySmall!.copyWith(color: AppColors.muted),
      ),
      expansionTileTheme: const ExpansionTileThemeData(
        iconColor: AppColors.muted,
        collapsedIconColor: AppColors.muted,
        textColor: AppColors.deep,
        collapsedTextColor: AppColors.deep,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        labelStyle: text.labelMedium!.copyWith(color: AppColors.success),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        hintStyle: text.bodyLarge!.copyWith(color: AppColors.muted),
        helperStyle: text.labelSmall!.copyWith(color: AppColors.muted),
        errorStyle: text.labelSmall!.copyWith(color: AppColors.red),
        helperMaxLines: 3,
        errorMaxLines: 3,
        border: _fieldBorder(AppColors.fieldBorder),
        enabledBorder: _fieldBorder(AppColors.fieldBorder),
        disabledBorder: _fieldBorder(AppColors.cardBorder),
        focusedBorder: _fieldBorder(AppColors.slate, 2),
        errorBorder: _fieldBorder(AppColors.red),
        focusedErrorBorder: _fieldBorder(AppColors.red, 2),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.slate,
        linearTrackColor: AppColors.track,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: text.bodySmall!.copyWith(color: Colors.white),
        shape: _rounded(AppRadius.row),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: _rounded(AppRadius.sheet),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyLarge!.copyWith(color: AppColors.muted),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.surface,
        shape: _rounded(AppRadius.row, const BorderSide(color: AppColors.cardBorder)),
        labelTextStyle: WidgetStatePropertyAll(text.bodyLarge),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(AppRadius.chip)),
        textStyle: text.labelSmall!.copyWith(color: Colors.white),
      ),

      extensions: [SemanticColors.light()],
    );
  }
}
