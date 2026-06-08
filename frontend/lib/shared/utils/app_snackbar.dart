import 'package:flutter/material.dart';
import 'package:frontend/core/network/app_error.dart';

final GlobalKey<ScaffoldMessengerState> appScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// Utility centralizzata per mostrare SnackBar con messaggi in italiano.
///
/// Classe con metodi statici per la gestione delle SnackBar; non istanziabile.
/// Gestisce tutti i sottotipi [AppError] con pattern matching esaustivo.
abstract class AppSnackbar {
  AppSnackbar._();

  /// Converte un errore in un messaggio italiano leggibile.
  ///
  /// Copre tutti e 6 i sottotipi di [AppError] + fallback per Object generico.
  static String messageFor(Object error) {
    if (error is AppError) {
      return switch (error) {
        NetworkError() => 'Nessuna connessione. Verifica la rete e riprova.',
        ValidationError(fields: final fields)
            when fields != null && fields.isNotEmpty =>
          _formatValidationFields(fields),
        ValidationError(message: final msg) =>
          msg ?? 'Dati non validi. Controlla i campi.',
        AuthError(isUnauthorized: true) =>
          'Sessione scaduta. Effettua nuovamente il login.',
        AuthError() => 'Operazione non consentita per il tuo ruolo.',
        StateConflictError(message: final msg) => msg,
        NotFoundError(message: final msg) => msg ?? 'Risorsa non trovata.',
        ServerError(statusCode: 503) =>
          'Servizio temporaneamente non disponibile.',
        ServerError(statusCode: final code) =>
          'Errore del server (${code ?? '?'}). Riprova più tardi.',
      };
    }
    return 'Si è verificato un errore imprevisto. Riprova.';
  }

  /// Mostra una [SnackBar] rossa con il messaggio derivato dall'errore.
  static void showError(BuildContext context, Object error) {
    _showSnackBar(
      context,
      message: messageFor(error),
      backgroundColor: Theme.of(context).colorScheme.error,
      duration: const Duration(seconds: 4),
    );
  }

  /// Mostra una [SnackBar] arancione con [message].
  static void showWarning(BuildContext context, String message) {
    _showSnackBar(context, message: message, backgroundColor: Colors.orange);
  }

  /// Mostra una [SnackBar] neutra con [message].
  static void showInfo(BuildContext context, String message) {
    _showSnackBar(
      context,
      message: message,
      backgroundColor: Theme.of(context).colorScheme.primary,
    );
  }

  /// Mostra una [SnackBar] verde con [message].
  static void showSuccess(BuildContext context, String message) {
    _showSnackBar(
      context,
      message: message,
      backgroundColor: Colors.green.shade700,
      duration: const Duration(seconds: 2),
    );
  }

  /// Mostra una [SnackBar] con [message] e [backgroundColor] opzionale.
  static void showMessage(
    BuildContext context,
    String message, {
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 4),
  }) {
    _showSnackBar(
      context,
      message: message,
      backgroundColor: backgroundColor ?? Theme.of(context).colorScheme.primary,
      duration: duration,
    );
  }

  static void _showSnackBar(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
    Duration duration = const Duration(seconds: 4),
  }) {
    final messenger =
        appScaffoldMessengerKey.currentState ??
        ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        duration: duration,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers privati
  // ---------------------------------------------------------------------------

  static String _formatValidationFields(Map<String, String> fields) {
    final entries = fields.entries.take(3).map((e) => '${e.key}: ${e.value}');
    final hasMore = fields.length > 3;
    return [...entries, if (hasMore) '... e altri errori'].join('\n');
  }
}
