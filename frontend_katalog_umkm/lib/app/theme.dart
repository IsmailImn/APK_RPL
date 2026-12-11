//import 'package:flutter/material.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors{
    static const bg = Color(0xFFFBF4E8);
    static const primary = Color(0xFF3A6234);
    static const dark = Color(0xFF244221);
    static const sageLight = Color(0xFFE6ECD6);
    static const promo = Color(0xFFB5532F);
    static const text = Color(0xFF2D2A22);
    static const muted = Color(0xFF6E6759);
    static const line = Color(0xFFE4D8C3);
}

ThemeData buildTheme() {
    final base = ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary, surface: AppColors.bg,
        ),
        scaffoldBackgroundColor: AppColors.bg
    );
    return base.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(bodyColor: AppColors.text, displayColor: AppColors.dark),
        filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
        ),
    );
}