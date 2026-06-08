import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/network/dio_interceptor.dart';

/// Factory per la creazione dell'istanza Dio configurata.
///
/// Il Dio risultante ha:
/// - baseUrl e timeout da ApiConstants
/// - DioInterceptor (JWT attach + refresh + mapping errori)
/// - LogInterceptor (solo in debug, mai in produzione)
///
/// L'istanza viene gestita come singleton tramite il dioProvider Riverpod.
class DioClient {
  DioClient._();

  /// Crea e configura un'istanza Dio con l'interceptor JWT.
  static Dio create({required DioInterceptor interceptor}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // QueuedInterceptor per gestione JWT con code concorrente
    dio.interceptors.add(interceptor);

    // Log di ogni richiesta/risposta in modalità debug
    // Da disabilitare o livellare in produzione
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: false,
        // Evita di loggare l'header Authorization con il token
        responseHeader: false,
        logPrint: (message) {
          // ignore: avoid_print
          assert(() {
            // ignore: avoid_print
            print('[DioClient] $message');
            return true;
          }());
        },
      ),
    );

    return dio;
  }
}
