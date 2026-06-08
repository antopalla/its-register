import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/shared/models/response/valutazione_aula_preview_response.dart';

/// Stato della schermata Scheda Valutazione Aula per un modulo/edizione.
class SchedaValutazioneAulaState {
  /// Dati anteprima (null durante il caricamento iniziale).
  final ValutazioneAulaPreviewResponse? preview;

  /// true mentre il PDF è in generazione.
  final bool downloading;

  const SchedaValutazioneAulaState({
    this.preview,
    this.downloading = false,
  });

  SchedaValutazioneAulaState copyWith({
    ValutazioneAulaPreviewResponse? preview,
    bool? downloading,
  }) =>
      SchedaValutazioneAulaState(
        preview: preview ?? this.preview,
        downloading: downloading ?? this.downloading,
      );
}

/// ViewModel scheda valutazione aula: FamilyAsyncNotifier (OOP).
/// Parametro: (moduloId, edizioneId).
class SchedaValutazioneAulaViewModel extends FamilyAsyncNotifier<
    SchedaValutazioneAulaState, ({int moduloId, int edizioneId})> {
  late int _moduloId;
  late int _edizioneId;

  /// Carica i dati anteprima della scheda valutazione aula.
  @override
  Future<SchedaValutazioneAulaState> build(
      ({int moduloId, int edizioneId}) arg) async {
    _moduloId = arg.moduloId;
    _edizioneId = arg.edizioneId;

    final preview = await ref.watch(
      moduloAulaPreviewProvider(
              (moduloId: _moduloId, edizioneId: _edizioneId))
          .future,
    );

    return SchedaValutazioneAulaState(preview: preview);
  }

  /// Genera il PDF della scheda valutazione aula e lo scarica nel browser.
  ///
  /// Chiama POST /api/moduli/{id}/doc-chiusura?tipo=VALUTAZIONE_AULA.
  /// Imposta [downloading]=true durante la generazione, false al termine.
  Future<void> downloadPdf() async {
    final s = state.valueOrNull;
    if (s == null) return;

    state = AsyncData(s.copyWith(downloading: true));
    try {
      final bytes = await ref
          .read(moduloRepositoryProvider)
          .generaDocumentoChiusura(_moduloId, 'VALUTAZIONE_AULA', _edizioneId);
      downloadFileBrowser(bytes, 'scheda_valutazione_aula_$_moduloId.pdf');
      state = AsyncData(s.copyWith(downloading: false));
    } catch (e) {
      state = AsyncData(s.copyWith(downloading: false));
      rethrow;
    }
  }
}

/// Provider per la scheda valutazione aula (family per moduloId+edizioneId).
final schedaValutazioneAulaViewModelProvider = AsyncNotifierProvider
    .family<SchedaValutazioneAulaViewModel, SchedaValutazioneAulaState,
        ({int moduloId, int edizioneId})>(
  SchedaValutazioneAulaViewModel.new,
);
