import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme)
        .copyWith(
          titleLarge: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          titleMedium: GoogleFonts.poppins(fontWeight: FontWeight.w500),
          titleSmall: GoogleFonts.poppins(fontWeight: FontWeight.w300),
          labelMedium: GoogleFonts.poppins(color: Colors.white),
        ),
  );
}
