import 'package:flutter/material.dart';

/// Palet warna "Rose Cream" NusaEvent Hub.
class AppColors {
  AppColors._();

  static const Color cream = Color(0xFFFFF8F0);
  static const Color pastelPink = Color(0xFFFFD6E0);
  static const Color rose = Color(0xFFF58CA5);
  static const Color coral = Color(0xFFE0485F);
  static const Color wine = Color(0xFF9E2A44);
  static const Color ink = Color(0xFF3B2128);
  static const Color muted = Color(0xFF8A6B73);

  /// Bayangan pink lembut untuk card.
  static const Color shadow = Color(0x26E0485F);

  /// Gradasi header: rose -> pink pastel -> cream (menyatu dengan background).
  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF58CA5), Color(0xFFFFB8C8), Color(0xFFFFF8F0)],
    stops: [0.0, 0.6, 1.0],
  );

  /// Gradasi aksen untuk tombol atau elemen penting.
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEF6A83), Color(0xFFE0485F)],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.coral,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.coral,
          onPrimary: Colors.white,
          secondary: AppColors.rose,
          surface: AppColors.cream,
        );

    final base = ThemeData(useMaterial3: true, colorScheme: scheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.ink,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppColors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.coral,
        unselectedItemColor: Color(0xFFB59AA1),
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 12),
        showUnselectedLabels: true,
        elevation: 12,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.coral,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.wine,
          minimumSize: const Size(0, 52),
          side: const BorderSide(color: AppColors.rose, width: 1.5),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.wine,
        contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
