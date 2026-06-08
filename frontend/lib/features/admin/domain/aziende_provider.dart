import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/i_azienda_repository.dart';
import 'package:frontend/shared/models/request/azienda_request.dart';
import 'package:frontend/shared/models/response/azienda_detail_response.dart';
import 'package:frontend/shared/models/response/azienda_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista aziende con CRUD ottimistico.
class AziendeNotifier extends BaseViewModel<List<AziendaResponse>> {
  late IAziendaRepository _repo;

  /// Carica la lista iniziale delle aziende dal server.
  @override
  Future<List<AziendaResponse>> build() async {
    _repo = ref.watch(aziendaRepositoryProvider);
    return _repo.ottieni();
  }

  /// Crea una nuova azienda e invalida la lista.
  Future<AziendaResponse> crea(AziendaRequest request) async {
    final nuova = await _repo.crea(request);
    ref.invalidateSelf();
    return nuova;
  }

  /// Aggiorna ottimisticamente l'azienda [id] nella lista locale.
  Future<void> aggiorna(int id, AziendaRequest request) async {
    state = const AsyncLoading<List<AziendaResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final aggiornata = await _repo.aggiorna(id, request);
      final lista = await future;
      return lista.map((a) => a.id == id ? aggiornata : a).toList();
    });
  }

  /// Rimuove ottimisticamente l'azienda [id] dalla lista locale.
  Future<void> elimina(int id) async {
    state = const AsyncLoading<List<AziendaResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      await _repo.elimina(id);
      final lista = await future;
      return lista.where((a) => a.id != id).toList();
    });
  }
}

/// Provider per la gestione delle aziende.
final aziendeProvider =
    AsyncNotifierProvider<AziendeNotifier, List<AziendaResponse>>(
  AziendeNotifier.new,
);

/// Notifier per il dettaglio di un'azienda (tutor + stage).
class AziendaDetailNotifier
    extends FamilyAsyncNotifier<AziendaDetailResponse, int> {
  late IAziendaRepository _repo;

  /// Carica il dettaglio dell'azienda [arg] dal server.
  @override
  Future<AziendaDetailResponse> build(int arg) async {
    _repo = ref.watch(aziendaRepositoryProvider);
    return _repo.ottieniDettaglio(arg);
  }
}

/// Provider family per il dettaglio di una singola azienda.
final aziendaDetailProvider = AsyncNotifierProvider.family<AziendaDetailNotifier,
    AziendaDetailResponse, int>(AziendaDetailNotifier.new);
