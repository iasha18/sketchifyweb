import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color bg = Color(0xFFF3F5FB);
  static const Color primary = Color(0xFF6C63FF);
  static const Color accent = Color(0xFF7EE6C1);
  static const double radius = 18.0;

  static ThemeData lightTheme() {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: bg,
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      colorScheme: ColorScheme.fromSwatch().copyWith(primary: primary, secondary: accent),
    );
  }

  static List<BoxShadow> softShadows() => [
        BoxShadow(color: Colors.white.withOpacity(0.9), offset: const Offset(-8, -8), blurRadius: 24),
        BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(6, 6), blurRadius: 24),
      ];
}
