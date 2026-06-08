/// Stato immutabile dell'autenticazione, osservato dal redirect guard GoRouter
/// e da tutti i widget che mostrano contenuti dipendenti dal ruolo.
///
/// Implementa [ChangeNotifier] per essere usato come [refreshListenable] di GoRouter:
/// ogni volta che notifyListeners() viene chiamato, GoRouter rivaluta il redirect.
class AuthState {
  final bool isAuthenticated;
  final bool mustChangePassword;
  final String? ruolo;
  final int? userId;
  final String? email;
  final String? username;

  const AuthState({
    required this.isAuthenticated,
    required this.mustChangePassword,
    this.ruolo,
    this.userId,
    this.email,
    this.username,
  });

  /// Stato iniziale: non autenticato.
  const AuthState.unauthenticated()
      : isAuthenticated = false,
        mustChangePassword = false,
        ruolo = null,
        userId = null,
        email = null,
        username = null;

  /// Crea una copia con i campi specificati modificati.
  AuthState copyWith({
    bool? isAuthenticated,
    bool? mustChangePassword,
    String? ruolo,
    int? userId,
    String? email,
    String? username,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      mustChangePassword: mustChangePassword ?? this.mustChangePassword,
      ruolo: ruolo ?? this.ruolo,
      userId: userId ?? this.userId,
      email: email ?? this.email,
      username: username ?? this.username,
    );
  }

  @override
  String toString() =>
      'AuthState(auth=$isAuthenticated, ruolo=$ruolo, mustChange=$mustChangePassword)';
}
