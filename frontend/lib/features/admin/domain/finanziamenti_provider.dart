import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/i_finanziamento_repository.dart';
import 'package:frontend/shared/models/request/finanziamento_request.dart';
import 'package:frontend/shared/models/response/finanziamento_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista finanziamenti con CRUD ottimistico.
class FinanziamentiNotifier extends BaseViewModel<List<FinanziamentoResponse>> {
  late IFinanziamentoRepository _repo;

  /// Carica la lista iniziale dei finanziamenti dal server.
  @override
  Future<List<FinanziamentoResponse>> build() async {
    _repo = ref.watch(finanziamentoRepositoryProvider);
    return _repo.ottieni();
  }

  /// Crea un nuovo finanziamento e invalida la lista.
  Future<FinanziamentoResponse> crea(FinanziamentoRequest request) async {
    final nuovo = await _repo.crea(request);
    ref.invalidateSelf();
    return nuovo;
  }

  /// Aggiorna ottimisticamente il finanziamento [id] nella lista locale.
  Future<void> aggiorna(int id, FinanziamentoRequest request) async {
    state = const AsyncLoading<List<FinanziamentoResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final aggiornato = await _repo.aggiorna(id, request);
      final lista = await future;
      return lista.map((f) => f.id == id ? aggiornato : f).toList();
    });
  }

  /// Rimuove ottimisticamente il finanziamento [id] dalla lista locale.
  Future<void> elimina(int id) async {
    state = const AsyncLoading<List<FinanziamentoResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      await _repo.elimina(id);
      final lista = await future;
      return lista.where((f) => f.id != id).toList();
    });
  }
}

/// Provider per la gestione dei finanziamenti.
final finanziamentiProvider =
    AsyncNotifierProvider<FinanziamentiNotifier, List<FinanziamentoResponse>>(
  FinanziamentiNotifier.new,
);
