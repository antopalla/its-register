import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/features/voti/domain/docente_moduli_provider.dart';
import 'package:frontend/features/voti/domain/docente_valutazioni_viewmodel.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato della schermata Scheda Aula Moduli: lista moduli docente con stato gate.
class SchedaAulaModuliState {
  final List<ModuloValutazioneEntry> moduli;

  const SchedaAulaModuliState({required this.moduli});

  SchedaAulaModuliState copyWith({List<ModuloValutazioneEntry>? moduli}) =>
      SchedaAulaModuliState(moduli: moduli ?? this.moduli);
}

/// ViewModel schermata Scheda Aula Moduli: estende BaseViewModel (OOP).
/// Replica la logica di DocenteValutazioniViewModel per il flusso Scheda Aula.
class SchedaAulaModuliViewModel extends BaseViewModel<SchedaAulaModuliState> {
  /// Carica la lista moduli del docente dal source canonico assegnazioni+edizioni
  /// e il gate per ciascuno.
  @override
  Future<SchedaAulaModuliState> build() async {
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

    return SchedaAulaModuliState(moduli: moduliConGate);
  }
}

/// Provider per la schermata Scheda Aula Moduli. Separato da
/// docenteValutazioniViewModelProvider: ogni schermata ha il proprio provider.
final schedaAulaModuliViewModelProvider =
    AsyncNotifierProvider<SchedaAulaModuliViewModel, SchedaAulaModuliState>(
      SchedaAulaModuliViewModel.new,
    );
