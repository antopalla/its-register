import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/i_modulo_repository.dart';
import 'package:frontend/shared/models/request/modulo_request.dart';
import 'package:frontend/shared/models/response/gate_valutazione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/models/response/valutazione_aula_preview_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista moduli con CRUD ottimistico.
class ModuliNotifier extends BaseViewModel<List<ModuloResponse>> {
  late IModuloRepository _repo;

  /// Carica la lista iniziale dei moduli dal server.
  @override
  Future<List<ModuloResponse>> build() async {
    _repo = ref.watch(moduloRepositoryProvider);
    return _repo.ottieni();
  }

  /// Crea un nuovo modulo e invalida la lista.
  Future<ModuloResponse> crea(ModuloRequest request) async {
    final nuovo = await _repo.crea(request);
    ref.invalidateSelf();
    return nuovo;
  }

  /// Aggiorna ottimisticamente il modulo [id] nella lista locale.
  Future<void> aggiorna(int id, ModuloRequest request) async {
    state = const AsyncLoading<List<ModuloResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final aggiornato = await _repo.aggiorna(id, request);
      final lista = await future;
      return lista.map((m) => m.id == id ? aggiornato : m).toList();
    });
  }

  /// Rimuove ottimisticamente il modulo [id] dalla lista locale.
  Future<void> elimina(int id) async {
    state = const AsyncLoading<List<ModuloResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      await _repo.elimina(id);
      final lista = await future;
      return lista.where((m) => m.id != id).toList();
    });
  }
}

/// Provider per la gestione dei moduli.
final moduliProvider =
    AsyncNotifierProvider<ModuliNotifier, List<ModuloResponse>>(
  ModuliNotifier.new,
);

/// Provider per il gate di valutazione di un modulo/edizione.
/// Parametro: record nominato (moduloId, edizioneId).
/// Chiamato una volta per modulo per determinare se la Scheda button è abilitata.
final moduloGateProvider = FutureProvider.family<GateValutazioneResponse,
    ({int moduloId, int edizioneId})>(
  (ref, params) async {
    final repo = ref.watch(moduloRepositoryProvider);
    return repo.ottieniGateValutazione(params.moduloId, params.edizioneId);
  },
);

/// Provider per l'anteprima della scheda valutazione aula di un modulo/edizione.
/// Parametro: record nominato (moduloId, edizioneId).
final moduloAulaPreviewProvider = FutureProvider.family<ValutazioneAulaPreviewResponse,
    ({int moduloId, int edizioneId})>(
  (ref, params) async {
    final repo = ref.watch(moduloRepositoryProvider);
    return repo.ottieniAnteprimaAula(params.moduloId, params.edizioneId);
  },
);
