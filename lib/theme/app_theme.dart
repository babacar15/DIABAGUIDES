import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Couleurs principales — Bleu DIABA GUIDES
  static const Color primary      = Color(0xFF1756B8);
  static const Color primaryDark  = Color(0xFF0D3D8A);
  static const Color primaryLight = Color(0xFFE6F1FB);

  // Accent doré
  static const Color gold         = Color(0xFFD4952A);
  static const Color goldLight    = Color(0xFFFDF3E0);

  // Neutres
  static const Color dark         = Color(0xFF1A1614);
  static const Color surface      = Color(0xFFFAFAF9);
  static const Color card         = Color(0xFFFFFFFF);
  static const Color muted        = Color(0xFF7A746F);
  static const Color subtle       = Color(0xFFB5AFA9);
  static const Color border       = Color(0x17000000);

  // Catégories
  static const Color market       = Color(0xFFFDF3E0);
  static const Color marketText   = Color(0xFF854F0B);
  static const Color supplier     = Color(0xFFEEEDFE);
  static const Color supplierText = Color(0xFF3C3489);
  static const Color restaurant   = Color(0xFFE3F2EC);
  static const Color restaurantText = Color(0xFF1D6E4A);
  static const Color hotel        = Color(0xFFE6F1FB);
  static const Color hotelText    = Color(0xFF0C447C);

  // Sémantiques
  static const Color success      = Color(0xFF1A7F4B);
  static const Color successLight = Color(0xFFE6F4EC);
  static const Color error        = Color(0xFFE24B4A);
  static const Color warning      = Color(0xFFD4952A);

  // Transports
  static const Color metro        = Color(0xFF1756B8);
  static const Color bus          = Color(0xFF0D3D8A);
}

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary:   AppColors.primary,
        secondary: AppColors.gold,
        surface:   AppColors.surface,
        error:     AppColors.error,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.surface,
      textTheme: GoogleFonts.soraTextTheme().copyWith(
        displayLarge:  GoogleFonts.sora(fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.dark),
        displayMedium: GoogleFonts.sora(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.dark),
        headlineLarge: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.dark),
        headlineMedium:GoogleFonts.sora(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.dark),
        titleLarge:    GoogleFonts.sora(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.dark),
        titleMedium:   GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.dark),
        bodyLarge:     GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.dark),
        bodyMedium:    GoogleFonts.sora(fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.dark),
        bodySmall:     GoogleFonts.sora(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.muted),
        labelSmall:    GoogleFonts.sora(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.muted),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.sora(
          fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:  AppColors.primary,
          foregroundColor:  Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
          textStyle: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.dark,
          minimumSize: const Size(double.infinity, 50),
          side: const BorderSide(color: AppColors.border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(color: AppColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        hintStyle: GoogleFonts.sora(color: AppColors.subtle, fontSize: 13),
        labelStyle: GoogleFonts.sora(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w600),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor:     AppColors.card,
        selectedItemColor:   AppColors.primary,
        unselectedItemColor: AppColors.subtle,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
      cardTheme: CardTheme(
        color: AppColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.card,
        selectedColor: AppColors.primaryLight,
        labelStyle: GoogleFonts.sora(fontSize: 12, fontWeight: FontWeight.w500),
        side: const BorderSide(color: AppColors.border, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
    );
  }
}
