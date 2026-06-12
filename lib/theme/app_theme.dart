import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {

  static ThemeData darkTheme = ThemeData(

    brightness: Brightness.dark,

    scaffoldBackgroundColor: const Color(0xff07152D),

    fontFamily: GoogleFonts.poppins().fontFamily,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff1A6DFF),
      brightness: Brightness.dark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),

    cardColor: const Color(0xff102A52),

    useMaterial3: true,

  );

}