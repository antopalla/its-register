import 'package:dio/dio.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:frontend/core/storage/secure_storage_service.dart';

/// Interceptor Dio per gestione JWT: attach token, refresh silenzioso, mapping errori.
///
/// Estende QueuedInterceptor (non Interceptor base) per serializzare le richieste
/// durante il refresh. Se 3 richieste falliscono con 401 simultaneamente,
/// il refresh avviene una sola volta e le altre aspettano in coda.
class DioInterceptor extends QueuedInterceptor {
  final SecureStorageService _storage;

  /// Callback per tentare il refresh silenzioso del token.
  /// Restituisce true se il refresh ha avuto successo.
  final Future<bool> Function() onRefreshToken;

  /// Callback per il logout forzato quando il refresh fallisce.
  /// Deve cancellare i token, disconnettere WebSocket e aggiornare authProvider.
  final void Function() onForceLogout;

  DioInterceptor({
    required SecureStorageService storage,
    required this.onRefreshToken,
    required this.onForceLogout,
  }) : _storage = storage;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;

    if (statusCode == 401) {
      // Senza refresh token (es. dopo logout) non tentare refresh né forzare logout:
      // evita la cascata di logout su richieste in volo post-disconnessione.
      final hadRefreshToken = await _storage.getRefreshToken() != null;
      if (!hadRefreshToken) {
        return handler.next(_mapError(err));
      }

      // Tenta il refresh: il Dio separato per il refresh è gestito dall'AuthService
      // per evitare il loop infinito con questo interceptor
      final refreshed = await onRefreshToken();
      if (refreshed) {
        // Ritenta la richiesta originale con il nuovo access token
        final newToken = await _storage.getAccessToken();
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

        // Usa un Dio pulito (senza questo interceptor) per il retry
        try {
          final retryDio = Dio();
          final response = await retryDio.fetch<dynamic>(err.requestOptions);
          return handler.resolve(response);
        } on DioException catch (retryError) {
          return handler.next(_mapError(retryError));
        }
      }
      // Refresh fallito: logout forzato e notifica al provider
      onForceLogout();
    }

    handler.next(_mapError(err));
  }

  /// Mappa gli errori HTTP/rete in AppError per la gestione uniforme nei ViewModel.
  DioException _mapError(DioException err) {
    final appError = _toAppError(err);
    // Propaga l'AppError come extra per i ViewModel
    return DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: appError,
      message: err.message,
    );
  }

  AppError _toAppError(DioException err) {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError) {
      return const NetworkError();
    }

    final statusCode = err.response?.statusCode ?? 0;

    // Relational pattern su int (non-nullable) per supportare `>= 500`
    return switch (statusCode) {
      400 => ValidationError(
          message: _extractMessage(err),
          fields: _extractFields(err),
        ),
      401 => const AuthError(isUnauthorized: true),
      403 => const AuthError(),
      404 => NotFoundError(message: _extractMessage(err)),
      409 => StateConflictError(
          message: _extractMessage(err) ??
              'Operazione non consentita per lo stato corrente',
        ),
      422 => ValidationError(
          message: _extractMessage(err),
          fields: _extractFields(err),
        ),
      >= 500 => ServerError(
          statusCode: statusCode,
          message: _extractMessage(err),
        ),
      _ => ServerError(
          statusCode: statusCode == 0 ? null : statusCode,
          message: err.message,
        ),
    };
  }

  String? _extractMessage(DioException err) {
    try {
      final data = err.response?.data;
      if (data is Map<String, dynamic>) {
        return data['message'] as String? ??
            data['error'] as String? ??
            data['title'] as String?;
      }
    } catch (_) {}
    return null;
  }

  Map<String, String>? _extractFields(DioException err) {
    try {
      final data = err.response?.data;
      if (data is Map<String, dynamic>) {
        final errors = data['errors'] ?? data['fieldErrors'];
        if (errors is Map) {
          return errors.map((k, v) => MapEntry(k.toString(), v.toString()));
        }
      }
    } catch (_) {}
    return null;
  }
}
