import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography scale. Headings use Sora (geometric, confident) and body text
/// uses Inter (highly legible for long-form paragraphs).
class AppTextStyles {
  AppTextStyles._();

  static TextStyle heading({required Color color}) => GoogleFonts.sora(
        color: color,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.5,
      );

  static TextStyle body({required Color color}) => GoogleFonts.inter(
        color: color,
        fontWeight: FontWeight.w400,
        height: 1.6,
      );

  static TextStyle label({required Color color}) => GoogleFonts.inter(
        color: color,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      );
}
