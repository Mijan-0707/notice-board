import 'package:flutter/material.dart';

/// Design tokens derived from the Notice 101 brief palette:
/// #0891B2 (primary teal), #E6F6FA (soft tint), #0F2530 (deep ink), #E5484D (error).
class AppColors {
  AppColors._();

  // Brand & semantic palette
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryTint = Color(0xFFE6F6FA);
  static const Color deepInk = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);
  static const Color errorTint = Color(0xFFFDECEC);

  // Light mode surfaces & text
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightReadSurface = Color(0xFFF3F6F8);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightUnreadBorder = Color(0xFFB6E3EE);
  static const Color lightTextPrimary = deepInk;
  static const Color lightTextSecondary = Color(0xFF475569);
  static const Color lightTextMuted = Color(0xFF94A3B8);
  static const Color lightSkeleton = Color(0xFFE2E8F0);

  // Dark mode surfaces & text
  static const Color darkBackground = Color(0xFF0B1921);
  static const Color darkSurface = deepInk;
  static const Color darkReadSurface = Color(0xFF132C39);
  static const Color darkPrimaryTint = Color(0xFF113946);
  static const Color darkBorder = Color(0xFF1E3A4A);
  static const Color darkUnreadBorder = Color(0xFF165B70);
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkTextMuted = Color(0xFF64748B);
  static const Color darkSkeleton = Color(0xFF1A3544);
  static const Color darkErrorTint = Color(0xFF3A1A1D);
}
