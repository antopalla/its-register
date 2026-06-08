import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/router/app_router.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';

/// Provider per il GoRouter configurato con il redirect guard auth.
///
/// [refreshListenable] punta ad [authServiceProvider] (ChangeNotifier):
/// ogni volta che AuthService chiama notifyListeners() (login/logout/refresh),
/// GoRouter rivaluta automaticamente il redirect guard.
final routerProvider = Provider<GoRouter>((ref) {
  final authService = ref.read(authServiceProvider);

  return AppRouter.create(
    refreshListenable: authService,
    isAuthenticated: () => authService.state.isAuthenticated,
    mustChangePassword: () => authService.state.mustChangePassword,
    ruolo: () => authService.state.ruolo,
    routes: AppRouter.buildRoutes(),
  );
});
