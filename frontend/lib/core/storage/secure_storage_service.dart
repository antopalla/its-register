import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Wrapper su flutter_secure_storage per la gestione sicura dei token JWT.
class SecureStorageService {
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _mustChangePasswordKey = 'must_change_password';

  // Opzioni platform-specifiche per massima sicurezza
  static const _androidOptions = AndroidOptions(
    encryptedSharedPreferences: true,
  );
  static const _iosOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock,
  );

  final FlutterSecureStorage _storage;

  SecureStorageService()
      : _storage = const FlutterSecureStorage(
          aOptions: _androidOptions,
          iOptions: _iosOptions,
        );

  /// Salva l'access token JWT nella storage sicura (chiave: `access_token`).
  Future<void> saveAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);

  /// Salva il refresh token nella storage sicura (chiave: `refresh_token`).
  Future<void> saveRefreshToken(String token) =>
      _storage.write(key: _refreshTokenKey, value: token);

  /// Legge l'access token JWT dalla storage sicura.
  ///
  /// Restituisce null se il token non è stato ancora salvato o è stato eliminato.
  Future<String?> getAccessToken() =>
      _storage.read(key: _accessTokenKey);

  /// Legge il refresh token dalla storage sicura.
  ///
  /// Restituisce null se il token non è presente (sessione scaduta o mai avviata).
  Future<String?> getRefreshToken() =>
      _storage.read(key: _refreshTokenKey);

  /// Persiste il flag mustChangePassword come stringa 'true'/'false'.
  ///
  /// Impostato a true al login quando il backend richiede il cambio obbligatorio.
  Future<void> saveMustChangePassword(bool value) =>
      _storage.write(key: _mustChangePasswordKey, value: value.toString());

  /// Legge il flag mustChangePassword dalla storage sicura.
  ///
  /// Restituisce false se il flag non è presente (default sicuro).
  Future<bool> getMustChangePassword() async {
    final value = await _storage.read(key: _mustChangePasswordKey);
    return value == 'true';
  }

  /// Elimina access token, refresh token e flag mustChangePassword.
  /// Chiamato al logout (sia volontario che forzato da 401).
  Future<void> deleteTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _mustChangePasswordKey);
  }
}
