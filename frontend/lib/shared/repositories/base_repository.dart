import 'package:dio/dio.dart';
import 'package:frontend/core/network/app_error.dart';

/// Classe astratta base per tutti i repository HTTP.
///
/// Fornisce metodi di utilità comuni:
/// - [handleDioError]: estrae l'AppError già mappato dal DioInterceptor
/// - [handleResponse]: deserializza una Response tipizzata
///
/// Tutte le implementazioni estendono BaseRepository e implementano
/// la rispettiva interfaccia I*Repository (binding dinamico OOP).
abstract class BaseRepository {
  /// Estrae l'AppError dalla DioException.
  ///
  /// Il DioInterceptor ha già mappato lo status HTTP in AppError
  /// e lo ha salvato in [DioException.error]. Se per qualsiasi motivo
  /// l'errore non è un AppError, ritorna NetworkError come fallback.
  AppError handleDioError(DioException e) {
    if (e.error is AppError) return e.error as AppError;
    // Errore di rete senza response (timeout, connessione rifiutata, ecc.)
    if (e.response == null) {
      return NetworkError(message: e.message);
    }
    return ServerError(
      statusCode: e.response?.statusCode,
      message: e.message,
    );
  }

  /// Deserializza il body della response in un oggetto tipizzato.
  ///
  /// Lancia [FormatException] se il body non è un Map.
  T handleResponse<T>(
    Response<dynamic> response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return fromJson(data);
    }
    throw FormatException(
      'Risposta non valida dal server: ${data.runtimeType}',
    );
  }

  /// Deserializza il body della response in una lista di oggetti tipizzati.
  List<T> handleListResponse<T>(
    Response<dynamic> response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final data = response.data;
    if (data is List) {
      return data
          .cast<Map<String, dynamic>>()
          .map(fromJson)
          .toList();
    }
    throw FormatException(
      'Risposta lista non valida dal server: ${data.runtimeType}',
    );
  }
}
