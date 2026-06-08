import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/documenti/domain/documenti_repository_providers.dart';
import 'package:frontend/features/documenti/domain/i_documento_repository.dart';
import 'package:frontend/shared/models/response/documento_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Progresso upload corrente (0.0-1.0), null se nessun upload in corso.
final uploadProgressProvider = StateProvider<double?>((ref) => null);

/// Notifier per l'elenco documenti caricati con supporto upload progressivo.
class DocumentiNotifier extends BaseViewModel<List<DocumentoResponse>> {
  late IDocumentoRepository _repo;

  /// Inizializza il provider con lista vuota (i documenti si caricano on-demand).
  @override
  Future<List<DocumentoResponse>> build() async {
    _repo = ref.watch(documentoRepositoryProvider);
    return [];
  }

  /// Carica un documento verso il server aggiornando [uploadProgressProvider] durante il trasferimento.
  Future<void> upload({
    required PlatformFile file,
    int? lezioneId,
    int? moduloId,
  }) async {
    state = const AsyncLoading<List<DocumentoResponse>>().copyWithPrevious(
      state,
    );
    try {
      final doc = await _repo.upload(
        file: file,
        lezioneId: lezioneId,
        moduloId: moduloId,
        onProgress: (sent, total) {
          if (total > 0) {
            ref.read(uploadProgressProvider.notifier).state = sent / total;
          }
        },
      );
      ref.read(uploadProgressProvider.notifier).state = null;
      state = AsyncData([doc, ...(state.valueOrNull ?? [])]);
    } catch (e, st) {
      // Azzera la progress bar anche in caso di errore.
      ref.read(uploadProgressProvider.notifier).state = null;
      state = AsyncError(e, st);
      rethrow;
    }
  }

  /// Carica i documenti esistenti per la lezione [lezioneId] dal server.
  /// Sostituisce la lista corrente con i documenti della lezione specificata.
  Future<void> ottieniPerLezione(int lezioneId) async {
    // Nessun copyWithPrevious: evita che dati di una lezione precedente
    // vengano mostrati brevemente prima del caricamento.
    state = const AsyncLoading<List<DocumentoResponse>>();
    state = await AsyncValue.guard(() => _repo.ottieniPerLezione(lezioneId));
  }

  /// Carica i materiali DISPONIBILI per una o piu lezioni.
  ///
  /// Usato dal TUTOR nella schermata documenti per aggregare i file caricati
  /// dal DOCENTE nelle lezioni dell'edizione selezionata.
  Future<void> ottieniMaterialiPerLezioni(List<int> lezioneIds) async {
    if (lezioneIds.isEmpty) {
      state = const AsyncData([]);
      return;
    }

    state = const AsyncLoading<List<DocumentoResponse>>();
    state = await AsyncValue.guard(() async {
      final responses = await Future.wait(
        lezioneIds.map(_repo.ottieniMaterialiLezione),
      );
      final documenti =
          responses
              .expand((docs) => docs)
              .fold<Map<int, DocumentoResponse>>(<int, DocumentoResponse>{}, (
                acc,
                documento,
              ) {
                acc[documento.id] = documento;
                return acc;
              })
              .values
              .toList()
            ..sort(
              (a, b) => a.nome.toLowerCase().compareTo(b.nome.toLowerCase()),
            );
      return documenti;
    });
  }

  /// Scarica il contenuto del documento [id] come byte array.
  Future<List<int>> scarica(int id) => _repo.scarica(id);

  /// Elimina il documento [id] e lo rimuove dalla lista corrente.
  Future<void> elimina(int id) async {
    final prev = state.valueOrNull ?? const <DocumentoResponse>[];
    state = const AsyncLoading<List<DocumentoResponse>>().copyWithPrevious(
      state,
    );
    try {
      await _repo.elimina(id);
      state = AsyncData(prev.where((documento) => documento.id != id).toList());
    } catch (e, st) {
      state = AsyncError<List<DocumentoResponse>>(
        e,
        st,
      ).copyWithPrevious(state);
      rethrow;
    }
  }
}

/// Provider per la gestione dei documenti e upload.
final documentiProvider =
    AsyncNotifierProvider<DocumentiNotifier, List<DocumentoResponse>>(
      DocumentiNotifier.new,
    );

/// Provider per i materiali DISPONIBILI di una singola lezione: usato da STUDENTE.
///
/// FutureProvider.family indicizzato per lezioneId: ogni lezione ha la propria
/// cache indipendente; non interferisce con [documentiProvider] usato dal DOCENTE.
final materialiLezioneProvider =
    FutureProvider.family<List<DocumentoResponse>, int>((ref, lezioneId) async {
      final repo = ref.watch(documentoRepositoryProvider);
      return repo.ottieniMaterialiLezione(lezioneId);
    });
