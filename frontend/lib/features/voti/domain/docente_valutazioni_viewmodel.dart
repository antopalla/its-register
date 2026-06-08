import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/features/voti/domain/docente_moduli_provider.dart';
import 'package:frontend/shared/models/response/gate_valutazione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Rappresenta un modulo assegnato al Docente con il suo stato del gate.
class ModuloValutazioneEntry {
  final int moduloId;
  final String moduloNome;
  final int edizioneId;
  final String edizioneNome;

  /// Stato del gate: null mentre il dato è in caricamento.
  final GateValutazioneResponse? gate;

  const ModuloValutazioneEntry({
    required this.moduloId,
    required this.moduloNome,
    required this.edizioneId,
    required this.edizioneNome,
    this.gate,
  });

  ModuloValutazioneEntry copyWithGate(GateValutazioneResponse gate) =>
      ModuloValutazioneEntry(
        moduloId: moduloId,
        moduloNome: moduloNome,
        edizioneId: edizioneId,
        edizioneNome: edizioneNome,
        gate: gate,
      );
}

/// Stato della schermata Valutazioni Docente con lista moduli e stati gate.
class DocenteValutazioniState {
  final List<ModuloValutazioneEntry> moduli;

  const DocenteValutazioniState({required this.moduli});

  DocenteValutazioniState copyWith({List<ModuloValutazioneEntry>? moduli}) =>
      DocenteValutazioniState(moduli: moduli ?? this.moduli);
}

/// ViewModel schermata Valutazioni Docente: estende BaseViewModel (OOP).
class DocenteValutazioniViewModel
    extends BaseViewModel<DocenteValutazioniState> {
  /// Carica la lista moduli del docente dal source canonico assegnazioni+edizioni
  /// e il gate per ciascuno.
  @override
  Future<DocenteValutazioniState> build() async {
    final moduliAssegnati = await ref.watch(docenteModuliProvider.future);
    final moduli = moduliAssegnati
        .map(
          (entry) => ModuloValutazioneEntry(
            moduloId: entry.moduloId,
            moduloNome: entry.moduloNome,
            edizioneId: entry.edizioneId,
            edizioneNome: entry.edizioneNome,
          ),
        )
        .toList();

    final gates = await Future.wait(
      moduli.map(
        (m) => ref.watch(
          moduloGateProvider((
            moduloId: m.moduloId,
            edizioneId: m.edizioneId,
          )).future,
        ),
      ),
    );

    final moduliConGate = [
      for (var i = 0; i < moduli.length; i++) moduli[i].copyWithGate(gates[i]),
    ];

    return DocenteValutazioniState(moduli: moduliConGate);
  }
}

/// Provider per la schermata Valutazioni Docente.
final docenteValutazioniViewModelProvider =
    AsyncNotifierProvider<DocenteValutazioniViewModel, DocenteValutazioniState>(
      DocenteValutazioniViewModel.new,
    );
