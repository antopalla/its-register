import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/auth/data/http_auth_repository.dart';
import 'package:frontend/features/auth/domain/i_auth_repository.dart';

/// Provider per operazioni auth che richiedono un Bearer token JWT.
///
/// Usa il Dio autenticato (con DioInterceptor) per gli endpoint che
/// richiedono che l'utente sia già loggato:
/// - POST /api/auth/primo-accesso  (cambio password obbligatorio al primo login)
/// - POST /api/auth/cambia-password (cambio password volontario)
///
final authenticatedAuthRepositoryProvider = Provider<IAuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return HttpAuthRepository(dio);
});
