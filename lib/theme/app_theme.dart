import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Couleurs « métier » absentes de ColorScheme (reprises de la maquette).
class CouleursApp {
  static const accent = Color(0xFFF59E0B);
  static const accentConteneur = Color(0xFFFFEEDE);
  static const surAccentConteneur = Color(0xFF472A00);
  static const texteMenu = Color(0xFFD9E2FF);
  static const succes = Color(0xFF15803D);
  static const succesConteneur = Color(0xFFDCFCE7);
  static const surSuccesConteneur = Color(0xFF14532D);
}

class AppTheme {
  static const _couleurs = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF14213D),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFD9E2FF),
    onPrimaryContainer: Color(0xFF0D1B36),
    secondary: Color(0xFF2563EB),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFDBE1FF),
    onSecondaryContainer: Color(0xFF00174B),
    tertiary: Color(0xFFF59E0B),
    onTertiary: Color(0xFF14213D),
    error: Color(0xFFBA1A1A),
    onError: Colors.white,
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    surface: Color(0xFFF8FAFC),
    onSurface: Color(0xFF0B1C30),
    onSurfaceVariant: Color(0xFF505F76),
    outline: Color(0xFF8292AA),
    outlineVariant: Color(0xFFCBD5E1),
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFF1F5F9),
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Color(0xFFE2E8F0),
    surfaceContainerHighest: Color(0xFFCBD5E1),
    scrim: Color(0xFF14213D),
  );

  static ThemeData clair() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: _couleurs,
      scaffoldBackgroundColor: _couleurs.surface,
    );

    final themeDeBase = base.textTheme;
    TextStyle? inter(TextStyle? style) =>
        style == null ? null : GoogleFonts.inter(textStyle: style);
    final corps = themeDeBase.copyWith(
      displayLarge: inter(themeDeBase.displayLarge),
      displayMedium: inter(themeDeBase.displayMedium),
      displaySmall: inter(themeDeBase.displaySmall),
      headlineLarge: inter(themeDeBase.headlineLarge),
      headlineMedium: inter(themeDeBase.headlineMedium),
      headlineSmall: inter(themeDeBase.headlineSmall),
      titleLarge: inter(themeDeBase.titleLarge),
      titleMedium: inter(themeDeBase.titleMedium),
      titleSmall: inter(themeDeBase.titleSmall),
      bodyLarge: inter(themeDeBase.bodyLarge),
      bodyMedium: inter(themeDeBase.bodyMedium),
      bodySmall: inter(themeDeBase.bodySmall),
      labelLarge: inter(themeDeBase.labelLarge),
      labelMedium: inter(themeDeBase.labelMedium),
      labelSmall: inter(themeDeBase.labelSmall),
    );
    TextStyle? poppins(TextStyle? style) =>
        style == null ? null : GoogleFonts.poppins(textStyle: style);

    final texte = corps.copyWith(
      displayLarge: poppins(themeDeBase.displayLarge)?.copyWith(
        fontSize: 36,
        height: 1.22,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: poppins(themeDeBase.displaySmall)?.copyWith(
        fontSize: 28,
        height: 1.22,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: poppins(themeDeBase.headlineLarge)?.copyWith(
        fontSize: 24,
        height: 1.25,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: poppins(themeDeBase.headlineMedium)?.copyWith(
        fontSize: 20,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: poppins(themeDeBase.headlineSmall)?.copyWith(
        fontSize: 20,
        height: 1.3,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: corps.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: corps.titleMedium?.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: corps.bodyLarge?.copyWith(fontSize: 16),
      bodyMedium: corps.bodyMedium?.copyWith(fontSize: 14),
      bodySmall: corps.bodySmall?.copyWith(fontSize: 13),
      labelLarge: corps.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: corps.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );

    return base.copyWith(
      textTheme: texte,
      appBarTheme: AppBarTheme(
        backgroundColor: _couleurs.surface,
        foregroundColor: _couleurs.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: texte.headlineSmall?.copyWith(
          color: _couleurs.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: _couleurs.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: _couleurs.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _couleurs.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _couleurs.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _couleurs.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _couleurs.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _couleurs.error, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _couleurs.error, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _couleurs.primary,
          foregroundColor: _couleurs.onPrimary,
          elevation: 2,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          textStyle: texte.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _couleurs.onSurface,
          backgroundColor: _couleurs.surfaceContainer,
          minimumSize: const Size.fromHeight(50),
          shape: const StadiumBorder(),
          side: BorderSide(color: _couleurs.outlineVariant),
          textStyle: texte.labelLarge,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: _couleurs.surfaceContainerLowest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _couleurs.surfaceContainer,
        indicatorColor: _couleurs.secondaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return texte.labelSmall?.copyWith(
            color: selected ? _couleurs.secondary : _couleurs.onSurfaceVariant,
          );
        }),
      ),
    );
  }
}
