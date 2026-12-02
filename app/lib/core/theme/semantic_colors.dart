import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Colors with a meaning of their own (deadline, filled by AI, checklist notes, map).
class SemanticColors extends ThemeExtension<SemanticColors> {
  final Color pendingConfirmBase;
  final Color pendingConfirmBorder;
  final Color pendingConfirmHighlight;
  final Color noteRedBase;
  final Color noteRedText;
  final Color noteAmberBase;
  final Color noteAmberText;
  final Color noteBlueBase;
  final Color noteBlueText;
  final Color notePlainBase;
  final Color notePlainText;
  final Color statusNormal;
  final Color dataUnavailable;
  final Color deadlineCriticalBase;
  final Color deadlineCriticalHighlight;
  final Color deadlineDot;
  final Color countdownBase;
  final Color countdownBorder;
  final Color countdownHighlight;
  final Color timeUnconfirmed;
  final Color sun;
  final Color mapWater;
  final Color mapLand;
  final Color mapCoast;
  final Color mapReturn;

  const SemanticColors({
    required this.pendingConfirmBase,
    required this.pendingConfirmBorder,
    required this.pendingConfirmHighlight,
    required this.noteRedBase,
    required this.noteRedText,
    required this.noteAmberBase,
    required this.noteAmberText,
    required this.noteBlueBase,
    required this.noteBlueText,
    required this.notePlainBase,
    required this.notePlainText,
    required this.statusNormal,
    required this.dataUnavailable,
    required this.deadlineCriticalBase,
    required this.deadlineCriticalHighlight,
    required this.deadlineDot,
    required this.countdownBase,
    required this.countdownBorder,
    required this.countdownHighlight,
    required this.timeUnconfirmed,
    required this.sun,
    required this.mapWater,
    required this.mapLand,
    required this.mapCoast,
    required this.mapReturn,
  });

  factory SemanticColors.light() => const SemanticColors(
        pendingConfirmBase: AppColors.amberBase,
        pendingConfirmBorder: AppColors.amberBorder,
        pendingConfirmHighlight: AppColors.amber,
        noteRedBase: AppColors.noteRedBase,
        noteRedText: AppColors.noteRed,
        noteAmberBase: AppColors.noteAmberBase,
        noteAmberText: AppColors.amber,
        noteBlueBase: AppColors.noteTealBase,
        noteBlueText: AppColors.noteTeal,
        notePlainBase: AppColors.notePlainBase,
        notePlainText: AppColors.ink,
        statusNormal: AppColors.check,
        dataUnavailable: AppColors.muted,
        deadlineCriticalBase: AppColors.redBase,
        deadlineCriticalHighlight: AppColors.red,
        deadlineDot: AppColors.redDot,
        countdownBase: AppColors.emberBase,
        countdownBorder: AppColors.emberBorder,
        countdownHighlight: AppColors.ember,
        timeUnconfirmed: AppColors.amber,
        sun: AppColors.sun,
        mapWater: AppColors.sky,
        mapLand: AppColors.ground,
        mapCoast: AppColors.coast,
        mapReturn: AppColors.emberRoute,
      );

  @override
  ThemeExtension<SemanticColors> copyWith() => this;

  @override
  ThemeExtension<SemanticColors> lerp(ThemeExtension<SemanticColors>? other, double t) {
    if (other is! SemanticColors) return this;
    return SemanticColors(
      pendingConfirmBase: Color.lerp(pendingConfirmBase, other.pendingConfirmBase, t)!,
      pendingConfirmBorder: Color.lerp(pendingConfirmBorder, other.pendingConfirmBorder, t)!,
      pendingConfirmHighlight: Color.lerp(pendingConfirmHighlight, other.pendingConfirmHighlight, t)!,
      noteRedBase: Color.lerp(noteRedBase, other.noteRedBase, t)!,
      noteRedText: Color.lerp(noteRedText, other.noteRedText, t)!,
      noteAmberBase: Color.lerp(noteAmberBase, other.noteAmberBase, t)!,
      noteAmberText: Color.lerp(noteAmberText, other.noteAmberText, t)!,
      noteBlueBase: Color.lerp(noteBlueBase, other.noteBlueBase, t)!,
      noteBlueText: Color.lerp(noteBlueText, other.noteBlueText, t)!,
      notePlainBase: Color.lerp(notePlainBase, other.notePlainBase, t)!,
      notePlainText: Color.lerp(notePlainText, other.notePlainText, t)!,
      statusNormal: Color.lerp(statusNormal, other.statusNormal, t)!,
      dataUnavailable: Color.lerp(dataUnavailable, other.dataUnavailable, t)!,
      deadlineCriticalBase: Color.lerp(deadlineCriticalBase, other.deadlineCriticalBase, t)!,
      deadlineCriticalHighlight: Color.lerp(deadlineCriticalHighlight, other.deadlineCriticalHighlight, t)!,
      deadlineDot: Color.lerp(deadlineDot, other.deadlineDot, t)!,
      countdownBase: Color.lerp(countdownBase, other.countdownBase, t)!,
      countdownBorder: Color.lerp(countdownBorder, other.countdownBorder, t)!,
      countdownHighlight: Color.lerp(countdownHighlight, other.countdownHighlight, t)!,
      timeUnconfirmed: Color.lerp(timeUnconfirmed, other.timeUnconfirmed, t)!,
      sun: Color.lerp(sun, other.sun, t)!,
      mapWater: Color.lerp(mapWater, other.mapWater, t)!,
      mapLand: Color.lerp(mapLand, other.mapLand, t)!,
      mapCoast: Color.lerp(mapCoast, other.mapCoast, t)!,
      mapReturn: Color.lerp(mapReturn, other.mapReturn, t)!,
    );
  }
}
