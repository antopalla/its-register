import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';

/// Entry canonica modulo+edizione assegnata al docente autenticato.
class DocenteModuloAssegnato {
  final int moduloId;
  final String moduloNome;
  final int edizioneId;
  final String edizioneNome;
  final ModuloResponse modulo;

  const DocenteModuloAssegnato({
    required this.moduloId,
    required this.moduloNome,
    required this.edizioneId,
    required this.edizioneNome,
    required this.modulo,
  });
}

/// Provider canonico dei moduli assegnati al docente.
///
/// Carica solo le edizioni visibili al docente autenticato e, per ciascuna,
/// i moduli scoped dal backend. Non dipende da `lezioniProvider`, quindi
/// continua a restituire i moduli assegnati anche quando hanno zero lezioni.
final docenteModuliProvider = FutureProvider<List<DocenteModuloAssegnato>>((
  ref,
) async {
  final repo = ref.watch(edizioneRepositoryProvider);
  final edizioni = await ref.watch(docenteVisibleEdizioniProvider.future);

  final moduliPerEdizione = await Future.wait(
    edizioni.map((edizione) async {
      final moduli = await repo.ottieniModuli(edizione.id);
      return moduli
          .map(
            (modulo) => DocenteModuloAssegnato(
              moduloId: modulo.id,
              moduloNome: modulo.nome,
              edizioneId: edizione.id,
              edizioneNome: edizione.nome,
              modulo: modulo,
            ),
          )
          .toList();
    }),
  );

  final entries = moduliPerEdizione.expand((items) => items).toList()
    ..sort((left, right) {
      final edizioneCmp = left.edizioneNome.compareTo(right.edizioneNome);
      if (edizioneCmp != 0) {
        return edizioneCmp;
      }
      return left.moduloNome.compareTo(right.moduloNome);
    });

  return entries;
});
