import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/chat/domain/i_conversazione_repository.dart';
import 'package:frontend/shared/models/request/conversazione_request.dart';
import 'package:frontend/shared/models/request/partecipante_request.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista conversazioni dell'utente corrente.
class ConversazioniNotifier extends BaseViewModel<List<ConversazioneResponse>> {
  late IConversazioneRepository _repo;

  /// Carica la lista iniziale delle conversazioni dal server.
  @override
  Future<List<ConversazioneResponse>> build() async {
    _repo = ref.watch(conversazioneRepositoryProvider);
    return _repo.ottieni();
  }

  /// Crea una nuova conversazione e invalida la lista.
  Future<ConversazioneResponse> crea(ConversazioneRequest request) async {
    final nuova = await _repo.crea(request);
    ref.invalidateSelf();
    return nuova;
  }

  /// Aggiunge un partecipante alla conversazione [id] e aggiorna la lista locale.
  Future<void> aggiungiPartecipante(int id, PartecipanteRequest request) async {
    final aggiornata = await _repo.aggiungiPartecipante(id, request);
    state = AsyncData(
      (state.valueOrNull ?? [])
          .map((c) => c.id == id ? aggiornata : c)
          .toList(),
    );
  }

  /// Elimina la conversazione DIRETTA [id] e la rimuove dalla lista locale.
  Future<void> elimina(int id) async {
    await _repo.elimina(id);
    state = AsyncData(
      (state.valueOrNull ?? []).where((c) => c.id != id).toList(),
    );
  }
}

/// Provider per la gestione delle conversazioni chat.
final conversazioniProvider =
    AsyncNotifierProvider<ConversazioniNotifier, List<ConversazioneResponse>>(
  ConversazioniNotifier.new,
);
