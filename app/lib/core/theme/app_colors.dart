import 'package:flutter/material.dart';

/// The "Dusk" palette. Screens read these through the theme, SemanticColors or ItemKind.
class AppColors {
  // Core
  static const Color deep = Color(0xFF1F4468);
  static const Color slate = Color(0xFF2C5580);
  static const Color sky = Color(0xFFB9D0E4);
  static const Color skyPale = Color(0xFFDCE8F2);
  static const Color mist = Color(0xFFE6EFF6);
  static const Color check = Color(0xFF2A7370);

  // Surfaces and lines
  static const Color ground = Color(0xFFF0F4F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFD3DEE9);
  static const Color fieldBorder = Color(0xFFB9C9D9);
  static const Color divider = Color(0xFFE9EFF5);
  static const Color track = Color(0xFFDDE6EF);

  // Text
  static const Color ink = Color(0xFF14202B);
  static const Color muted = Color(0xFF3F4C5A);

  // Deadline / error
  static const Color red = Color(0xFF9E1F18);
  static const Color redBase = Color(0xFFFBE7E5);
  static const Color redDot = Color(0xFFC2362C);

  // Countdown
  static const Color ember = Color(0xFFA63F24);
  static const Color emberBase = Color(0xFFFCE9E2);
  static const Color emberBorder = Color(0xFFF3CDBD);
  static const Color emberRoute = Color(0xFFC2573A);

  // Filled by AI / unconfirmed
  static const Color amber = Color(0xFF6F4800);
  static const Color amberBase = Color(0xFFFEF7E6);
  static const Color amberBorder = Color(0xFFE6C583);

  // Success
  static const Color success = Color(0xFF1F5E5B);
  static const Color successBase = Color(0xFFDCEEED);

  // Checklist rows
  static const Color noteRed = Color(0xFF85261B);
  static const Color noteRedBase = Color(0xFFFBE9E6);
  static const Color noteAmberBase = Color(0xFFFDF0D3);
  static const Color noteTeal = Color(0xFF0C4C53);
  static const Color noteTealBase = Color(0xFFE0EDEE);
  static const Color notePlainBase = Color(0xFFF5F7F6);

  // Item types: icon on its circle
  static const Color flight = slate;
  static const Color flightTint = mist;
  static const Color hotel = Color(0xFF64478A);
  static const Color hotelTint = Color(0xFFEFE9F5);
  static const Color car = Color(0xFF17616A);
  static const Color carTint = Color(0xFFE0EFF0);
  static const Color parking = Color(0xFF7E4B00);
  static const Color parkingTint = Color(0xFFFBEFDC);
  static const Color place = Color(0xFF97364F);
  static const Color placeTint = Color(0xFFF9E6EB);

  // Weather and map
  static const Color sun = Color(0xFFC07A1B);
  static const Color coast = Color(0xFF9CB6CE);

  // Text and icons on the dusk sky
  static const Color skyInk = mist;
  static const Color skyPeach = Color(0xFFF6C3A9);
}
