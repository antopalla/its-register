import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/mixins/loggable_mixin.dart';
import 'package:frontend/core/network/app_error.dart';

/// ViewModel base con logging strutturato e gestione errori uniforme.
///
/// Tutti i ViewModel di dominio estendono questa classe (ereditarietà OOP).
/// Il mixin [LoggableMixin] aggiunge logInfo/logWarning/logError con il nome
/// della classe nel prefisso: mai print() in produzione.
abstract class BaseViewModel<T> extends AsyncNotifier<T> with LoggableMixin {
  /// Gestisce un errore impostando lo stato e loggando.
  ///
  /// Override nelle sottoclassi per comportamenti specifici
  /// (es. mostrare un dialog per StateConflictError).
  void handleError(AppError error) {
    logError('Errore gestito: $error');
    state = AsyncValue.error(error, StackTrace.current);
  }

  /// Esegue un'operazione asincrona con gestione errori centralizzata.
  /// Preserva i dati correnti durante il loading (no layout shift).
  Future<void> eseguiConGuard(
    Future<T> Function() operazione,
  ) async {
    // AsyncLoading con type parameter non può essere const
    // ignore: prefer_const_constructors
    state = AsyncLoading<T>().copyWithPrevious(state);
    state = await AsyncValue.guard(operazione);
  }
}
