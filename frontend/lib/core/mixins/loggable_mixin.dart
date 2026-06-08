import 'package:logger/logger.dart';

/// Mixin per logging strutturato nei ViewModel critici.
///
/// Aggiungere `with LoggableMixin` ai ViewModel e Repository per ottenere
/// log con il nome della classe nel prefisso.
///
mixin LoggableMixin {
  Logger get _logger => Logger(
        printer: PrettyPrinter(
          methodCount: 1,
          errorMethodCount: 5,
          lineLength: 80,
          colors: true,
          printEmojis: true,
        ),
      );

  /// Registra un messaggio informativo con il nome della classe nel prefisso.
  void logInfo(String message) =>
      _logger.i('[${runtimeType.toString()}] $message');

  /// Registra un avviso: situazione anomala ma non bloccante.
  void logWarning(String message) =>
      _logger.w('[${runtimeType.toString()}] $message');

  /// Registra un errore con stack trace opzionale.
  ///
  /// [error] e [stackTrace] sono inclusi nell'output di log se forniti.
  void logError(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.e(
        '[${runtimeType.toString()}] $message',
        error: error,
        stackTrace: stackTrace,
      );

  /// Registra un messaggio di debug: visibile solo in modalità debug.
  void logDebug(String message) =>
      _logger.d('[${runtimeType.toString()}] $message');
}
