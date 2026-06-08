/// Gerarchia di errori dell'applicazione.
///
/// Sealed class con pattern matching esaustivo: il compilatore garantisce
/// che ogni sottotipo sia gestito nel DioInterceptor e nei ViewModel.
sealed class AppError {
  const AppError();
}

/// Errore di rete: timeout, assenza di connessione, host irraggiungibile.
/// UI: banner "Sei offline", dati in cache, scritture disabilitate.
final class NetworkError extends AppError {
  final String? message;
  const NetworkError({this.message});

  @override
  String toString() => 'NetworkError(${message ?? 'nessuna connessione'})';
}

/// Errore di validazione: HTTP 400 (campi non validi) o HTTP 422 (import CSV).
final class ValidationError extends AppError {
  /// Mappa campo, messaggio di errore per gli errori inline (HTTP 400).
  final Map<String, String>? fields;

  /// Messaggio generico per errori non legati a un campo specifico.
  final String? message;

  const ValidationError({this.fields, this.message});

  @override
  String toString() =>
      'ValidationError(fields: $fields, message: $message)';
}

/// Errore di autenticazione/autorizzazione: HTTP 401 o 403.
/// UI 401: refresh silenzioso, poi logout + redirect /login + SnackBar.
/// UI 403: SnackBar rossa "Operazione non consentita per il tuo ruolo".
final class AuthError extends AppError {
  final String? message;
  final bool isUnauthorized;

  const AuthError({this.message, this.isUnauthorized = false});

  @override
  String toString() => 'AuthError(${message ?? 'non autorizzato'})';
}

/// Conflitto di stato: HTTP 409.
/// Si verifica quando si tenta un'azione su un'entità nel
/// stato sbagliato (es. modificare una lezione già completata).
/// UI: dialog esplicativa con il messaggio del backend.
final class StateConflictError extends AppError {
  final String message;
  const StateConflictError({required this.message});

  @override
  String toString() => 'StateConflictError($message)';
}

/// Risorsa non trovata: HTTP 404.
/// UI: SnackBar rossa "Risorsa non trovata."
final class NotFoundError extends AppError {
  final String? message;
  const NotFoundError({this.message});

  @override
  String toString() => 'NotFoundError(${message ?? 'risorsa non trovata'})';
}

/// Errore generico del server: HTTP 5xx.
/// UI: banner arancione persistente con bottone "Riprova".
final class ServerError extends AppError {
  final int? statusCode;
  final String? message;
  const ServerError({this.statusCode, this.message});

  @override
  String toString() =>
      'ServerError(statusCode: $statusCode, message: $message)';
}
