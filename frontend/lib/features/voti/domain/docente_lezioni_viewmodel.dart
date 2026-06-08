import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato della schermata Lezioni Docente con rolling window e filtri attivi.
class DocenteLezioniState {
  final List<LezioneResponse> tutte;
  final List<LezioneResponse> filtrate;
  final bool mostraTutto;
  final int? edizioneIdFiltro;
  final int? moduloIdFiltro;
  final String? dataInizioFiltro;
  final String? dataFineFiltro;

  const DocenteLezioniState({
    required this.tutte,
    required this.filtrate,
    this.mostraTutto = false,
    this.edizioneIdFiltro,
    this.moduloIdFiltro,
    this.dataInizioFiltro,
    this.dataFineFiltro,
  });

  DocenteLezioniState copyWith({
    List<LezioneResponse>? tutte,
    List<LezioneResponse>? filtrate,
    bool? mostraTutto,
    Object? edizioneIdFiltro = _sentinel,
    Object? moduloIdFiltro = _sentinel,
    Object? dataInizioFiltro = _sentinel,
    Object? dataFineFiltro = _sentinel,
  }) {
    return DocenteLezioniState(
      tutte: tutte ?? this.tutte,
      filtrate: filtrate ?? this.filtrate,
      mostraTutto: mostraTutto ?? this.mostraTutto,
      edizioneIdFiltro: edizioneIdFiltro == _sentinel
          ? this.edizioneIdFiltro
          : edizioneIdFiltro as int?,
      moduloIdFiltro: moduloIdFiltro == _sentinel
          ? this.moduloIdFiltro
          : moduloIdFiltro as int?,
      dataInizioFiltro: dataInizioFiltro == _sentinel
          ? this.dataInizioFiltro
          : dataInizioFiltro as String?,
      dataFineFiltro: dataFineFiltro == _sentinel
          ? this.dataFineFiltro
          : dataFineFiltro as String?,
    );
  }
}

/// Sentinel per distinguere null esplicito da "non passato" in copyWith.
const _sentinel = Object();

/// ViewModel della schermata Lezioni Docente: estende BaseViewModel (OOP).
class DocenteLezioniViewModel extends BaseViewModel<DocenteLezioniState> {
  /// Carica tutte le lezioni del docente e applica la finestra mobile iniziale.
  @override
  Future<DocenteLezioniState> build() async {
    final lezioni = await ref.watch(lezioniProvider.future);
    return DocenteLezioniState(
      tutte: lezioni,
      filtrate: _applicaRollingWindow(lezioni),
    );
  }

  /// Applica il filtro finestra mobile: ultimi 30 giorni + tutte le future.
  List<LezioneResponse> _applicaRollingWindow(List<LezioneResponse> lezioni) {
    final soglia = DateTime.now().toUtc().subtract(const Duration(days: 30));
    final sogliaStr =
        '${soglia.year.toString().padLeft(4, '0')}-${soglia.month.toString().padLeft(2, '0')}-${soglia.day.toString().padLeft(2, '0')}';
    return lezioni.where((l) => l.data.compareTo(sogliaStr) >= 0).toList()
      ..sort((a, b) => a.data.compareTo(b.data));
  }

  /// Applica tutti i filtri attivi sulla lista base (rolling window o tutte).
  List<LezioneResponse> _applicaFiltri(DocenteLezioniState s) {
    List<LezioneResponse> lista =
        s.mostraTutto ? s.tutte : _applicaRollingWindow(s.tutte);
    if (s.edizioneIdFiltro != null) {
      lista = lista.where((l) => l.edizioneId == s.edizioneIdFiltro).toList();
    }
    if (s.moduloIdFiltro != null) {
      lista = lista.where((l) => l.moduloId == s.moduloIdFiltro).toList();
    }
    if (s.dataInizioFiltro != null) {
      lista = lista
          .where((l) => l.data.compareTo(s.dataInizioFiltro!) >= 0)
          .toList();
    }
    if (s.dataFineFiltro != null) {
      lista = lista
          .where((l) => l.data.compareTo(s.dataFineFiltro!) <= 0)
          .toList();
    }
    lista.sort((a, b) => a.data.compareTo(b.data));
    return lista;
  }

  /// Imposta uno o più filtri e ricalcola le lezioni filtrate.
  void impostaFiltro({
    int? edizioneId,
    int? moduloId,
    String? dataInizio,
    String? dataFine,
  }) {
    final s = state.valueOrNull;
    if (s == null) return;
    final nuovoStato = s.copyWith(
      edizioneIdFiltro: edizioneId,
      moduloIdFiltro: moduloId,
      dataInizioFiltro: dataInizio,
      dataFineFiltro: dataFine,
    );
    state = AsyncData(nuovoStato.copyWith(filtrate: _applicaFiltri(nuovoStato)));
  }

  /// Alterna tra finestra mobile e visualizzazione completa di tutte le lezioni.
  void toggleMostraTutto() {
    final s = state.valueOrNull;
    if (s == null) return;
    final nuovoStato = s.copyWith(mostraTutto: !s.mostraTutto);
    state = AsyncData(nuovoStato.copyWith(filtrate: _applicaFiltri(nuovoStato)));
  }
}

/// Provider per la schermata Lezioni Docente.
final docenteLezioniViewModelProvider =
    AsyncNotifierProvider<DocenteLezioniViewModel, DocenteLezioniState>(
  DocenteLezioniViewModel.new,
);
