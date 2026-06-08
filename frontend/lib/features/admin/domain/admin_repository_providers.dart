import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/admin/data/http_azienda_repository.dart';
import 'package:frontend/features/admin/data/http_edizione_repository.dart';
import 'package:frontend/features/admin/data/http_finanziamento_repository.dart';
import 'package:frontend/features/admin/data/http_modulo_repository.dart';
import 'package:frontend/features/admin/data/http_utente_repository.dart';
import 'package:frontend/features/admin/domain/i_azienda_repository.dart';
import 'package:frontend/features/admin/domain/i_edizione_repository.dart';
import 'package:frontend/features/admin/domain/i_finanziamento_repository.dart';
import 'package:frontend/features/admin/domain/i_modulo_repository.dart';
import 'package:frontend/features/admin/domain/i_utente_repository.dart';

final utenteRepositoryProvider = Provider<IUtenteRepository>((ref) {
  return HttpUtenteRepository(ref.watch(dioProvider));
});

final aziendaRepositoryProvider = Provider<IAziendaRepository>((ref) {
  return HttpAziendaRepository(ref.watch(dioProvider));
});

final finanziamentoRepositoryProvider =
    Provider<IFinanziamentoRepository>((ref) {
  return HttpFinanziamentoRepository(ref.watch(dioProvider));
});

final edizioneRepositoryProvider = Provider<IEdizioneRepository>((ref) {
  return HttpEdizioneRepository(ref.watch(dioProvider));
});

final moduloRepositoryProvider = Provider<IModuloRepository>((ref) {
  return HttpModuloRepository(ref.watch(dioProvider));
});
