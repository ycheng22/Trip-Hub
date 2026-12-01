import 'package:flutter/material.dart';
import 'app_colors.dart';

class SemanticColors extends ThemeExtension<SemanticColors> {
  final Color pendingConfirmBase;
  final Color pendingConfirmHighlight;
  
  final Color noteRedBase;
  final Color noteRedText;
  
  final Color noteAmberBase;
  final Color noteAmberText;
  
  final Color noteBlueBase;
  final Color noteBlueText;
  
  final Color offlineBannerBase;
  final Color offlineBannerText;
  
  final Color statusNormal;
  final Color dataUnavailable;
  
  final Color deadlineCriticalBase;
  final Color deadlineCriticalHighlight;
  
  final Color timeUnconfirmed;

  const SemanticColors({
    required this.pendingConfirmBase,
    required this.pendingConfirmHighlight,
    required this.noteRedBase,
    required this.noteRedText,
    required this.noteAmberBase,
    required this.noteAmberText,
    required this.noteBlueBase,
    required this.noteBlueText,
    required this.offlineBannerBase,
    required this.offlineBannerText,
    required this.statusNormal,
    required this.dataUnavailable,
    required this.deadlineCriticalBase,
    required this.deadlineCriticalHighlight,
    required this.timeUnconfirmed,
  });

  factory SemanticColors.light() {
    return const SemanticColors(
      pendingConfirmBase: AppColors.warningContainer,
      pendingConfirmHighlight: AppColors.secondary,
      
      noteRedBase: AppColors.errorContainer,
      noteRedText: AppColors.onErrorContainer,
      
      noteAmberBase: AppColors.warningContainer,
      noteAmberText: AppColors.secondary,
      
      noteBlueBase: AppColors.primaryContainer,
      noteBlueText: AppColors.onPrimaryContainer,
      
      offlineBannerBase: AppColors.surfaceVariant,
      offlineBannerText: AppColors.onSurfaceVariant,
      
      statusNormal: AppColors.success,
      dataUnavailable: AppColors.onSurfaceVariant,
      
      deadlineCriticalBase: AppColors.errorContainer,
      deadlineCriticalHighlight: AppColors.error,
      
      timeUnconfirmed: AppColors.secondary,
    );
  }

  @override
  ThemeExtension<SemanticColors> copyWith() {
    return this; 
  }

  @override
  ThemeExtension<SemanticColors> lerp(ThemeExtension<SemanticColors>? other, double t) {
    if (other is! SemanticColors) {
      return this;
    }
    return SemanticColors(
      pendingConfirmBase: Color.lerp(pendingConfirmBase, other.pendingConfirmBase, t)!,
      pendingConfirmHighlight: Color.lerp(pendingConfirmHighlight, other.pendingConfirmHighlight, t)!,
      noteRedBase: Color.lerp(noteRedBase, other.noteRedBase, t)!,
      noteRedText: Color.lerp(noteRedText, other.noteRedText, t)!,
      noteAmberBase: Color.lerp(noteAmberBase, other.noteAmberBase, t)!,
      noteAmberText: Color.lerp(noteAmberText, other.noteAmberText, t)!,
      noteBlueBase: Color.lerp(noteBlueBase, other.noteBlueBase, t)!,
      noteBlueText: Color.lerp(noteBlueText, other.noteBlueText, t)!,
      offlineBannerBase: Color.lerp(offlineBannerBase, other.offlineBannerBase, t)!,
      offlineBannerText: Color.lerp(offlineBannerText, other.offlineBannerText, t)!,
      statusNormal: Color.lerp(statusNormal, other.statusNormal, t)!,
      dataUnavailable: Color.lerp(dataUnavailable, other.dataUnavailable, t)!,
      deadlineCriticalBase: Color.lerp(deadlineCriticalBase, other.deadlineCriticalBase, t)!,
      deadlineCriticalHighlight: Color.lerp(deadlineCriticalHighlight, other.deadlineCriticalHighlight, t)!,
      timeUnconfirmed: Color.lerp(timeUnconfirmed, other.timeUnconfirmed, t)!,
    );
  }
}
