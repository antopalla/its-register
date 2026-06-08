import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/voti/domain/voti_provider.dart';
import 'package:frontend/features/voti/domain/voti_repository_providers.dart';
import 'package:frontend/shared/models/enums/tipo_voto.dart';
import 'package:frontend/shared/models/request/voto_request.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/voto_response.dart';

/// Stato della schermata Scheda Valutazione Studente.
class SchedaValutazioneStudenteState {
  /// Studenti iscritti all'edizione (filtro per stato ATTIVA).
  final List<IscrizioneEdizioneResponse> iscrizioni;

  /// Voti esistenti per questo modulo, indicizzati per studenteId.
  final Map<int, List<VotoResponse>> votiPerStudente;

  /// true se un salvataggio voto è in corso (per disabilitare il pulsante).
  final bool salvataggioInCorso;

  /// Insieme degli studenteId per cui è in corso il download del PDF individuale.
  final Set<int> downloadingStudenti;

  const SchedaValutazioneStudenteState({
    required this.iscrizioni,
    required this.votiPerStudente,
    this.salvataggioInCorso = false,
    this.downloadingStudenti = const {},
  });

  SchedaValutazioneStudenteState copyWith({
    List<IscrizioneEdizioneResponse>? iscrizioni,
    Map<int, List<VotoResponse>>? votiPerStudente,
    bool? salvataggioInCorso,
    Set<int>? downloadingStudenti,
  }) =>
      SchedaValutazioneStudenteState(
        iscrizioni: iscrizioni ?? this.iscrizioni,
        votiPerStudente: votiPerStudente ?? this.votiPerStudente,
        salvataggioInCorso: salvataggioInCorso ?? this.salvataggioInCorso,
        downloadingStudenti: downloadingStudenti ?? this.downloadingStudenti,
      );
}

/// ViewModel scheda valutazione studente: FamilyAsyncNotifier (OOP).
/// Parametro: (moduloId, edizioneId) per caricare dati della scheda specifica.
class SchedaValutazioneStudenteViewModel extends FamilyAsyncNotifier<
    SchedaValutazioneStudenteState, ({int moduloId, int edizioneId})> {
  late int _moduloId;
  late int _edizioneId;

  /// Carica iscritti all'edizione e voti esistenti per il modulo.
  @override
  Future<SchedaValutazioneStudenteState> build(
      ({int moduloId, int edizioneId}) arg) async {
    _moduloId = arg.moduloId;
    _edizioneId = arg.edizioneId;

    final iscrizioni =
        await ref.watch(iscrizioniEdizioneProvider(_edizioneId).future);
    final attive = iscrizioni.where((i) => i.stato == 'ATTIVA').toList();

    // Carica i voti esistenti per ciascuno studente iscritto, filtra per moduloId
    final votoRepo = ref.read(votoRepositoryProvider);
    final votiPerStudente = <int, List<VotoResponse>>{};
    for (final i in attive) {
      final tuttiVoti = await votoRepo.ottieniPerStudente(i.studenteId);
      votiPerStudente[i.studenteId] =
          tuttiVoti.where((v) => v.moduloId == _moduloId).toList();
    }

    return SchedaValutazioneStudenteState(
      iscrizioni: attive,
      votiPerStudente: votiPerStudente,
    );
  }

  /// Inserisce un voto per uno studente e aggiorna lo stato ottimisticamente.
  Future<void> inserisciVoto({
    required int studenteId,
    required double valore,
    required TipoVoto tipo,
    String? note,
  }) async {
    final s = state.valueOrNull;
    if (s == null) return;
    state = AsyncData(s.copyWith(salvataggioInCorso: true));
    try {
      final request = VotoRequest(
        studenteId: studenteId,
        moduloId: _moduloId,
        valore: valore,
        tipo: tipo,
        note: note,
      );
      // Inserisce tramite votiProvider (ottimistico + notifica studente)
      await ref.read(votiProvider.notifier).inserisci(request);
      // Ricarica i voti per lo studente dopo l'insert
      final votoRepo = ref.read(votoRepositoryProvider);
      final aggiornati = await votoRepo.ottieniPerStudente(studenteId);
      final filtratiPerModulo =
          aggiornati.where((v) => v.moduloId == _moduloId).toList();
      final nuoviVoti =
          Map<int, List<VotoResponse>>.from(s.votiPerStudente);
      nuoviVoti[studenteId] = filtratiPerModulo;
      state = AsyncData(
          s.copyWith(votiPerStudente: nuoviVoti, salvataggioInCorso: false));
    } catch (e) {
      state = AsyncData(s.copyWith(salvataggioInCorso: false));
      rethrow;
    }
  }

  /// Scarica il PDF della scheda di valutazione per un singolo studente.
  ///
  /// Chiama GET /api/moduli/{id}/scheda-studente-pdf?edizioneId=&studenteId=.
  /// Imposta lo studenteId in [downloadingStudenti] durante il download.
  Future<void> downloadStudentePdf({
    required int studenteId,
    required String nome,
    required String cognome,
  }) async {
    final s = state.valueOrNull;
    if (s == null || s.downloadingStudenti.contains(studenteId)) return;
    final nuoviDownloading = Set<int>.from(s.downloadingStudenti)
      ..add(studenteId);
    state = AsyncData(s.copyWith(downloadingStudenti: nuoviDownloading));
    try {
      final bytes = await ref
          .read(moduloRepositoryProvider)
          .generaSchedaStudentePdf(_moduloId, _edizioneId, studenteId);
      downloadFileBrowser(
          bytes, 'scheda_${cognome}_${nome}_modulo_$_moduloId.pdf');
      final completati = Set<int>.from(state.valueOrNull?.downloadingStudenti ??
          nuoviDownloading)
        ..remove(studenteId);
      state = AsyncData(
          (state.valueOrNull ?? s).copyWith(downloadingStudenti: completati));
    } catch (e) {
      final completati = Set<int>.from(
          state.valueOrNull?.downloadingStudenti ?? nuoviDownloading)
        ..remove(studenteId);
      state = AsyncData(
          (state.valueOrNull ?? s).copyWith(downloadingStudenti: completati));
      rethrow;
    }
  }
}

/// Provider per la scheda valutazione studente (family per moduloId+edizioneId).
final schedaValutazioneStudenteViewModelProvider = AsyncNotifierProvider
    .family<SchedaValutazioneStudenteViewModel,
        SchedaValutazioneStudenteState, ({int moduloId, int edizioneId})>(
  SchedaValutazioneStudenteViewModel.new,
);
