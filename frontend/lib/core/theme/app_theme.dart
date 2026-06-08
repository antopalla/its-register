import 'package:flutter/material.dart';

/// Tema visivo dell'applicazione ITS Register.
///
/// Colori ispirati all'identità ITS Academy:
/// - Bordeaux/rosso per identità ITS Academy (palette primaria)
/// - Grigio neutro: professionalità e leggibilità
/// - Rosso errore: errori e azioni distruttive
/// - Arancione warning: alert soglia assenze, server error
class AppTheme {
  AppTheme._();

  // --- Palette colori ---

  static const Color primaryBurgundy = Color(0xFF74273C);
  static const Color primaryBurgundyLight = Color(0xFF98445C);
  static const Color primaryBurgundyDark = Color(0xFF4E1528);

  static const Color neutralGrey = Color(0xFF757575);
  static const Color neutralGreyLight = Color(0xFFF5F5F5);
  static const Color neutralGreyDark = Color(0xFF424242);

  static const Color errorRed = Color(0xFFB71C1C);
  static const Color errorRedLight = Color(0xFFEF5350);

  static const Color warningOrange = Color(0xFFE65100);
  static const Color warningOrangeLight = Color(0xFFFF9800);

  static const Color successGreen = Color(0xFF2E7D32);
  static const Color infoBlue = Color(0xFF0D47A1);

  // Colori specifici per StatoLezioneChip
  static const Color statoPianificata = Color(0xFF9E9E9E);   // grigio
  static const Color statoInCorso = Color(0xFFF9A825);       // giallo
  static const Color statoCompletata = Color(0xFF2E7D32);    // verde scuro

  // Colori per MonteOreBadge (soglia assenze)
  static const Color badgeOk = Color(0xFF4CAF50);            // verde: < 50% soglia
  static const Color badgeWarning = Color(0xFFFF9800);       // arancione: avvicina soglia
  static const Color badgeDanger = Color(0xFFC62828);        // rosso: soglia raggiunta

  // Chat
  static const Color chatBubbleSent = Color(0xFF1B5E20);     // verde scuro: messaggi inviati
  static const Color chatBubbleReceived = Color(0xFFEEEEEE); // grigio chiaro: messaggi ricevuti

  // --- ThemeData light ---

  /// Tema Material 3 con palette bordeaux ITS Academy.
  ///
  /// Da usare come `theme: AppTheme.light` nel MaterialApp.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBurgundy,
          primary: primaryBurgundy,
          onPrimary: Colors.white,
          secondary: primaryBurgundyLight,
          onSecondary: Colors.white,
          error: errorRed,
          onError: Colors.white,
          surface: Colors.white,
          onSurface: neutralGreyDark,
        ),

        // AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBurgundy,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),

        // Bottoni primari
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBurgundy,
            foregroundColor: Colors.white,
            // Size(88, 48): altezza minima 48 senza larghezza infinita.
            // Size.fromHeight(48) = Size(∞, 48) causa crash se usato in Row.
            minimumSize: const Size(88, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        // Input form
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: primaryBurgundy, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: errorRed),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),

        // Card
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        ),

        // Chip
        chipTheme: ChipThemeData(
          backgroundColor: neutralGreyLight,
          selectedColor: primaryBurgundyLight.withAlpha(51),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        // Bottom navigation
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: primaryBurgundy,
          unselectedItemColor: neutralGrey,
          type: BottomNavigationBarType.fixed,
        ),

        // Tipografia: usa il sistema (Roboto su Android, SF Pro su iOS)
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: neutralGreyDark,
          ),
          headlineMedium: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: neutralGreyDark,
          ),
          titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: neutralGreyDark,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: neutralGreyDark,
          ),
          bodyLarge: TextStyle(fontSize: 16, color: neutralGreyDark),
          bodyMedium: TextStyle(fontSize: 14, color: neutralGrey),
          labelLarge: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      );
}
