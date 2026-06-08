import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/circolari/domain/circolari_repository_providers.dart';
import 'package:frontend/features/circolari/domain/i_circolare_repository.dart';
import 'package:frontend/shared/models/request/circolare_request.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista circolari con pubblicazione.
class CircolariNotifier extends BaseViewModel<List<CircolareResponse>> {
  late ICircolareRepository _repo;

  /// Carica la lista iniziale delle circolari dal server.
  @override
  Future<List<CircolareResponse>> build() async {
    _repo = ref.watch(circolareRepositoryProvider);
    return _repo.ottieni();
  }

  /// Pubblica una nuova circolare e invalida la lista.
  Future<CircolareResponse> pubblica(CircolareRequest request) async {
    final nuova = await _repo.pubblica(request);
    ref.invalidateSelf();
    return nuova;
  }
}

/// Provider per la gestione delle circolari.
final circolariProvider =
    AsyncNotifierProvider<CircolariNotifier, List<CircolareResponse>>(
  CircolariNotifier.new,
);
