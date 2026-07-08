import 'package:flutter/material.dart';

/// Central color palette. Inspired by the reference design's high-contrast
/// black/white split-screen look, reinterpreted with an indigo→cyan accent
/// gradient so it reads as distinctly its own identity.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF5B5FEF);
  static const Color secondary = Color(0xFF17D7C4);
  static const Color accent = Color(0xFFFF6584);

  static const Color darkBg = Color(0xFF0B0C10);
  static const Color darkSurface = Color(0xFF15171E);
  static const Color darkCard = Color(0xFF1C1F29);
  static const Color darkBorder = Color(0xFF2A2E3A);

  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE7E9F2);

  static const Color textDarkPrimary = Color(0xFFF5F6FA);
  static const Color textDarkSecondary = Color(0xFFA0A4B8);

  static const Color textLightPrimary = Color(0xFF15171E);
  static const Color textLightSecondary = Color(0xFF5B5F73);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF7C5CFC), secondary],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
}
